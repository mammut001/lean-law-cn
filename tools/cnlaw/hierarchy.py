"""上位法和下位法（《立法法》）：能机械检查的那一部分。

1. 制定依据。条文或者序言里“根据《X》……制定本条例（本法、本解释……）”，或者“为了实施《X》……制定本条例”：找出 X，按数据库认出是哪份文件，
   比较位阶（宪法 > 法律 > 行政法规、监察法规；司法解释是对法律的解释，按它要依据法律来比较）。
   依据的位阶比本文件低、依据已经整部废止、依据不在数据库里，都列出来。
2. 上位法修改以后，下位法跟上没有。依据（上位法）的现行版本比本文件晚公布：本文件写成时照的是上位法的旧版本。
   这本身不算冲突；本文件引用上位法的条，如果在上位法现行版本里已经挪到别的条或者改了内容（跨法律引用的
   版本对照），就是“条号或内容已经对不上”，要有人看。
3. 设定权。《行政处罚法》第十条：限制人身自由的行政处罚只能由法律设定。行政法规、监察法规的条文里写了
   “处……N日以下拘留”，而同一款没有提到哪部法律的，列出来让人判断（程序只能找出来，不能下结论）。

更多的检查（下位法的规定是否与上位法的规定相抵触）要读懂条文的意思，这里不做。
"""
from __future__ import annotations

import re
from dataclasses import dataclass, field

from .crossrefs import Library, norm

BASIS = re.compile(r"(?:根据|依据|依照)([^。；]{0,200}?)(?:特)?制定本(?:法|条例|规定|办法|细则|解释|决定|规则|实施条例|"
                   r"批复|实施细则)")
# “为了贯彻实施《X》……制定本条例”：实施、执行后面紧跟着书名号才算
IMPL = re.compile(r"(?:实施|执行)((?:《[^《》]+》[、和及与]?)+)[^。；]{0,160}?(?:特)?制定本(?:法|条例|规定|办法|细则|解释|决定|规则)")
BRACKET = re.compile(r"《([^《》]+)》")
ALIAS = re.compile(r"[（(]以下(?:简称|称)[^）)]*[）)]")
DETAIN = re.compile(r"处(?:以)?[^，。；被]{0,16}?(?:\d+|[一二三四五六七八九十]+)日(?:以上[^，。；]{0,6}日)?以下(?:的)?(?:行政)?拘留")
LAWREF = re.compile(r"《[^》]*法》|[^，。；、（）《》]{1,14}法(?:第|的规定|有关规定)|法律规定|有关法律")

RANK = {"宪法": 4, "法律": 3, "法律解释": 3, "修正案": 3, "有关法律问题和重大问题的决定": 3,
        "有关法律问题和重大问题的决定（部分）": 3, "行政法规": 2, "监察法规": 2, "司法解释": 1}
RANK_NAME = {4: "宪法", 3: "法律", 2: "行政法规", 1: "司法解释"}


@dataclass
class Mention:
    name: str                 # 原文里的写法（书名号连同）
    start: int                # 在 text 里的位置
    law: str                  # 规范名
    status: str               # higher | same | lower | repealed | unknown
    upper: object | None = None   # 认出的文件（flk_corpus.Entry）
    full: bool = False        # 书名号里正好是那份文件的标题


@dataclass
class Basis:
    doc: object               # 本文件（Entry）
    loc: tuple                # ("para", 条, 之, 第几款（从 0 数）) 或 ("preamble", 第几段)
    text: str                 # 那一款（或序言那一段）的全文
    clause: str               # “根据……制定本……”
    mentions: list[Mention] = field(default_factory=list)


def _texts(off, d):
    for a in d.articles[:3]:
        for k, p in enumerate(a.paras[:2]):
            yield ("para", a.num, a.suffix, k), p.text
    for k, t in enumerate(off.preamble[:8]):
        yield ("preamble", k), t


def _bare(seg: str, base: int, lib: Library) -> list[tuple[str, int, str]]:
    """书名号以外的法律名（“根据宪法”“根据药品管理法和其他有关法律”）：从左到右取最长的已知名。"""
    out, i = [], 0
    while i < len(seg):
        hit = None
        for n in range(min(40, len(seg) - i), 1, -1):
            cand = seg[i:i + n]
            if norm(cand) in lib.names and (cand.endswith(("法", "法典", "条例", "决定")) or cand == "宪法"):
                hit = cand
                break
        if hit:
            out.append((hit, base + i, norm(hit)))
            i += len(hit)
        else:
            i += 1
    return out


def find_bases(e, off, d, lib: Library) -> list[Basis]:
    """一份文件的制定依据（只看开头三条的前两款和序言）。"""
    for loc, text in _texts(off, d):
        m = BASIS.search(text) or IMPL.search(text)
        if not m:
            continue
        b = Basis(e, loc, text, m.group(0))
        lo, hi = m.span(1)
        mask = lambda x: "\x00" * len(x.group(0))
        seg = ALIAS.sub(mask, text[lo:hi])       # “（以下简称《条例》）”是简称的定义，不是又一个依据
        names = [(x.group(0), lo + x.start(), norm(x.group(1))) for x in BRACKET.finditer(seg)]
        names += _bare(BRACKET.sub(mask, seg), lo, lib)
        seen = set()
        for name, at, law in sorted(names, key=lambda x: x[1]):
            up = lib.version(law, e)
            key = up.bbbs if up is not None else law
            if key in seen:                      # 同一个依据写了两遍（先全称、后简称）
                continue
            seen.add(key)
            mt = Mention(name, at, law, "unknown", up)
            if up is not None:
                r0, r1 = RANK.get(e.group, 0), RANK.get(up.group, 0)
                mt.status = "higher" if r1 > r0 else "same" if r1 == r0 else "lower"
                mt.full = name == f"《{up.title}》"
            elif law in lib.repealed:
                mt.status = "repealed"
            b.mentions.append(mt)
        return [b]
    return []


@dataclass
class Detain:
    doc: object
    article: tuple            # (条, 之)
    para: int                 # 第几款（从 0 数）
    text: str
    match: str
    law_nearby: bool          # 同一句里、拘留之前提到了法律（“依照《……法》……处……拘留”）


def find_detentions(e, d) -> list[Detain]:
    """行政法规、监察法规里写明拘留天数的处罚。"""
    if e.group not in ("行政法规", "监察法规"):
        return []
    out = []
    for a in d.articles:
        for k, p in enumerate(a.paras):
            t = p.text + "".join(p.items)
            m = DETAIN.search(t)
            if m:
                head = t[:m.start()]
                head = head[max(head.rfind("。"), head.rfind("；")) + 1:]      # 拘留所在的那一句、拘留之前
                out.append(Detain(e, (a.num, a.suffix), k, t, m.group(0), bool(LAWREF.search(head))))
    return out
