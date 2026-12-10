"""读入民法典（8 个文件：七编 + 附则），给出条文、各章节数和全部引用。"""
from __future__ import annotations

from pathlib import Path

from .parse import parse_file, cn2int, HEAD_KIND_RE, Article, Book
from .refs import extract, resolves, leftovers, Ref

BOOKS = [  # (文件名, 编号, Lean 模块名)
    ("总则", 1, "Book1General"),
    ("物权编", 2, "Book2Property"),
    ("合同编", 3, "Book3Contract"),
    ("人格权编", 4, "Book4Personality"),
    ("婚姻家庭编", 5, "Book5Family"),
    ("继承编", 6, "Book6Succession"),
    ("侵权责任编", 7, "Book7Tort"),
    ("附则", 0, "Supplementary"),
]
BOOK_COUNT = 7


def chapter_of(article: Article) -> int | None:
    for h in article.path:
        m = HEAD_KIND_RE.match(h)
        if m and m.group(2) == "章":
            return cn2int(m.group(1))
    return None


class CivilCode:
    def __init__(self, folder: Path):
        self.books: list[tuple[int, str, Book]] = []
        self.sections: dict[tuple[int, int], int] = {}
        for fname, idx, mod in BOOKS:
            b = parse_file(folder / f"{fname}.md")
            self.books.append((idx, mod, b))
            chap = None
            for _, text in b.headings:
                m = HEAD_KIND_RE.match(text)
                if not m:
                    continue
                if m.group(2) == "章":
                    chap = cn2int(m.group(1))
                    self.sections.setdefault((idx, chap), 0)
                elif m.group(2) == "节" and chap is not None:
                    self.sections[(idx, chap)] += 1
        self.articles: list[Article] = [a for _, _, b in self.books for a in b.articles]
        self.book_of = {a.num: idx for idx, _, b in self.books for a in b.articles}
        self.shapes = {(a.num, a.suffix): a.shape for a in self.articles}

    def refs(self) -> list[Ref]:
        out = []
        for a in self.articles:
            ch = chapter_of(a)
            key = (self.book_of[a.num], ch) if ch else None
            out += extract(a, key, self.book_of[a.num] or None)
        return out

    def check(self, r: Ref) -> bool:
        return resolves(r.target, self.shapes, BOOK_COUNT, self.sections)

    def leftovers(self, refs: list[Ref]) -> list[tuple[int, str]]:
        return [(a.num, s) for a in self.articles for s in leftovers(a, refs)]
