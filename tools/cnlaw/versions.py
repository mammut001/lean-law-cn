"""对照旧版本：被引法律在引用之后修订过，原来引的那一条现在在哪里、还是不是原来的内容。

做法：找到引用方公布时施行的被引法律版本（数据库里标为"已修改"的旧版本），
  1. 看引用的目标在那个版本里在不在；
  2. 拿那个版本里被引那一条的全文，和现行版本比：
       same           同一个条号，全文一字不差
       cosmetic       同一个条号，只差标点、空格
       revised        同一个条号，内容改过（仍是相近的条文）
       moved          原文一字不差，现在在另一个条号
       moved_revised  原文改写后，最像的是另一个条号（程序估计）
       replaced       同一个条号现在是别的内容，原文在现行版本里找不到相近的
       deleted        现行版本没有这个条号，原文也找不到相近的
  另有 then_missing（当时的版本里也没有这个目标）、no_old（数据库里没有当时的版本）、
  range（"第N条至第M条"，不逐条对照）。
"""
from __future__ import annotations

import re
from dataclasses import dataclass
from difflib import SequenceMatcher

from .refs import resolves

SIMILAR = 0.6   # 相似度阈值（difflib 的 ratio）


def full(a) -> list[tuple[str, list[str]]]:
    """与 Lean 的 Article.full 对应：各款正文和各项。"""
    return [(p.text, list(p.items)) for p in a.paras]


def flat(a) -> str:
    return "".join(t + "".join(items) for t, items in full(a))


def norm(s: str) -> str:
    """去掉空白和标点，只比文字。"""
    return re.sub(r"[\s　，。、；：！？“”‘’（）《》〈〉,.;:!?()\"'<>【】—…·]", "", s)


def bigrams(s: str) -> set[str]:
    return {s[i:i + 2] for i in range(len(s) - 1)}


@dataclass
class Match:
    status: str
    to: tuple[int, int] | None = None   # moved / moved_revised：现行版本里的条号
    ratio: float = 0.0                  # 原文和现行同号条（或 to）的相似度
    seg_same: bool = False              # revised 时：被引的那一款（项）本身没变


class Comparer:
    """一份旧版本对现行版本，缓存逐条比较的结果。"""

    def __init__(self, old, new):
        self.old, self.new = old, new
        self.old_by = {(a.num, a.suffix): a for a in old.articles}
        self.new_by = {(a.num, a.suffix): a for a in new.articles}
        self.new_full = {}
        for a in new.articles:
            self.new_full.setdefault(repr(full(a)), (a.num, a.suffix))
        self.new_grams = [(a, bigrams(norm(flat(a)))) for a in new.articles]
        self.cache: dict = {}

    def then_resolves(self, t) -> bool:
        return resolves(t, self.old.shapes, self.old.n_books, self.old.sections)

    def article(self, key: tuple[int, int]) -> Match:
        if key in self.cache:
            return self.cache[key]
        o, n = self.old_by[key], self.new_by.get(key)
        if n is not None and full(o) == full(n):
            m = Match("same", ratio=1.0)
        elif repr(full(o)) in self.new_full:
            m = Match("moved", to=self.new_full[repr(full(o))], ratio=1.0)
        elif n is not None and norm(flat(o)) == norm(flat(n)):
            m = Match("cosmetic", ratio=1.0)
        else:
            text = norm(flat(o))
            g = bigrams(text)
            # 先用二元组粗筛，再对前几名算 difflib 相似度
            cands = sorted(self.new_grams, key=lambda x: -len(g & x[1]) / (len(g | x[1]) or 1))[:5]
            scored = [(SequenceMatcher(None, text, norm(flat(a)), autojunk=False).ratio(), (a.num, a.suffix))
                      for a, _ in cands]
            same = (SequenceMatcher(None, text, norm(flat(n)), autojunk=False).ratio() if n is not None else 0.0)
            best, to = max(scored, default=(0.0, None))
            if n is not None and same >= SIMILAR and same >= best - 0.05:
                m = Match("revised", ratio=same)
            elif best >= SIMILAR:
                m = Match("moved_revised", to=to, ratio=best)
            elif n is not None:
                m = Match("replaced", ratio=same)
            else:
                m = Match("deleted")
        self.cache[key] = m
        return m

    def compare(self, t) -> Match:
        """引用目标 t（条、款、项）：先看当时在不在，再比这一条。"""
        if not self.then_resolves(t):
            return Match("then_missing")
        if t.kind in ("articleRange", "book", "chapter", "section"):
            return Match("range")
        m = self.article((t.a, t.s))
        if m.status == "revised" and t.kind in ("para", "item"):
            o, n = self.old_by[(t.a, t.s)], self.new_by[(t.a, t.s)]
            if t.p <= len(n.paras):
                po, pn = o.paras[t.p - 1], n.paras[t.p - 1]
                if t.kind == "para":
                    m = Match(m.status, m.to, m.ratio, po.text == pn.text and po.items == pn.items)
                elif t.i <= len(pn.items):
                    m = Match(m.status, m.to, m.ratio, po.items[t.i - 1] == pn.items[t.i - 1])
        return m


def in_force(versions, when: str):
    """when 那天施行的版本：施行日期不晚于 when 的最后一个。versions: [(Entry, Doc)]"""
    vs = [(e, d) for e, d in versions if (e.effective or e.published) <= when]
    return max(vs, key=lambda x: x[0].effective or x[0].published) if vs else None
