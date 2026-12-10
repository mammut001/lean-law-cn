"""对整个语料（LawRefBook 快照）里的每一部现行法律、行政法规做同样的检查：

1. 结构：条号是否从 1 连续编号、有没有重复条号；
2. 引用：每处"本法第X条第X款第X项""前款""前条"能否在本文件里找到。

注意：这些检查针对的是语料快照的文字。发现的问题可能是法律本身的问题，也可能是
语料转录的问题，必须对照国家法律法规数据库（flk.npc.gov.cn）的官方文本复核。
"""
from __future__ import annotations

import os
import sqlite3
from dataclasses import dataclass
from pathlib import Path

from .parse import parse_file, cn2int, HEAD_KIND_RE, Article, Book
from .refs import extract, resolves, leftovers, Ref


@dataclass
class LawFile:
    name: str
    level: str          # 法律 / 行政法规 / 司法解释 / 部门规章 …
    folder: str
    publish: str
    valid_from: str
    expired: bool
    path: Path


def catalogue(root: Path) -> list[LawFile]:
    db = sqlite3.connect(root / "db.sqlite3")
    rows = db.execute(
        "select l.name, l.filename, c.folder, l.level, l.expired, l.publish, l.valid_from "
        "from law l join category c on l.category_id = c.id").fetchall()
    out = []
    for name, fn, folder, level, expired, publish, valid_from in rows:
        stem = fn or name
        cands = [root / folder / f"{stem}({publish}).md", root / folder / f"{stem}.md",
                 root / folder / name / f"{stem}.md"]
        path = next((c for c in cands if c.exists()), None)
        if path:
            out.append(LawFile(name, level, folder, publish or "", valid_from or "", bool(expired), path))
    return out


class Doc:
    """单个文件里的一部法律（编 / 章 / 节 / 条 / 款 / 项）。"""

    def __init__(self, src: Path | Book):
        self.raw: Book = src if isinstance(src, Book) else parse_file(src)
        self.articles: list[Article] = self.raw.articles
        self.sections: dict[tuple[int, int], int] = {}
        bk, ch = 1, None
        n_books = 0
        for _, text in self.raw.headings:
            m = HEAD_KIND_RE.match(text)
            if not m:
                continue
            kind, n = m.group(2), cn2int(m.group(1))
            if kind == "编":
                bk, n_books = n, max(n_books, n)
            elif kind == "章":
                ch = n
                self.sections.setdefault((bk, ch), 0)
            elif kind == "节" and ch is not None:
                self.sections[(bk, ch)] += 1
        self.n_books = n_books
        self.shapes = {(a.num, a.suffix): a.shape for a in self.articles}

    def _book_chapter(self, a: Article) -> tuple[int | None, int | None]:
        bk, ch = (1 if self.n_books else None), None
        for h in a.path:
            m = HEAD_KIND_RE.match(h)
            if m and m.group(2) == "编":
                bk = cn2int(m.group(1))
            elif m and m.group(2) == "章":
                ch = cn2int(m.group(1))
        return bk, ch

    def refs(self) -> list[Ref]:
        out = []
        for a in self.articles:
            bk, ch = self._book_chapter(a)
            key = ((bk or 1), ch) if ch else None
            out += extract(a, key, bk or 1)
        return out

    def check(self, r: Ref) -> bool:
        return resolves(r.target, self.shapes, self.n_books, self.sections)

    def structure_faults(self) -> list[str]:
        nums = [a.num for a in self.articles if a.suffix == 0]
        faults = []
        seen = set()
        for n in nums:
            if n in seen:
                faults.append(f"重复条号：第{n}条")
            seen.add(n)
        if nums:
            missing = sorted(set(range(1, max(nums) + 1)) - seen)
            if missing:
                faults.append("缺少条号：" + "、".join(f"第{n}条" for n in missing[:10])
                              + (f" 等 {len(missing)} 条" if len(missing) > 10 else ""))
        return faults

    def leftovers(self, refs: list[Ref]) -> list[str]:
        return [s for a in self.articles for s in leftovers(a, refs)]
