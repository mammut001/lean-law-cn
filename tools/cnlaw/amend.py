"""把刑法修正案用到刑法文本上，推出各次修正后的刑法。

数据库里的刑法只有两个版本：2009 年的（1997 年刑法加上 2009 年《关于修改部分法律的决定》改的用词，
没有并入刑法修正案）和现行的（并入了修正案（十一））。中间各版没有。修正案是一条条修改指令：
"将刑法第X条修改为：……""在刑法第X条中增加一款作为第Y款：……""在刑法第X条后增加一条，作为第X条之一：……"
"删去刑法第X条第Y款"。这里把指令逐条读出来，按时间顺序用到 2009 年的文本上。

用到修正案（十一）为止，结果应当与数据库的现行文本逐条一致；build.py 核对这一点，并在 Lean 里写成定理。
"""
from __future__ import annotations

import copy
import re
from dataclasses import dataclass, field
from pathlib import Path

from .official import _lines, docx_paragraphs
from .parse import ARTICLE_RE, ITEM_RE, NUM, SUBITEM_RE, Article, Para, cn2int

N = rf"({NUM})"
S = rf"(?:之({NUM}))?"
LAW = r"(?:在)?(?:刑法)?"     # 修正案（一）（四）有几处省了"刑法"或"在"
PATTERNS = [
    ("add_para_rewrite", re.compile(rf"在(?:刑法)?第{N}条{S}中增加[一二两]款作为第{N}款(?:、第{N}款)?，将该条修改为[：:]")),
    ("add_para", re.compile(rf"在(?:刑法)?第{N}条{S}中增加[一二两]款作为第{N}款(?:、第{N}款)?[：:]")),
    ("add_art", re.compile(rf"{LAW}第{N}条{S}后增加[一二两三四五六七八九十]条，?作为((?:第{NUM}条之{NUM}、?)+)[：:]")),
    ("add_item", re.compile(rf"刑法第{N}条{S}增加一项，作为第{N}项[：:]")),
    ("replace_item", re.compile(rf"将刑法第{N}条{S}第{N}项修改为[：:]")),
    ("replace_para", re.compile(rf"将刑法第{N}条{S}第{N}款(?:、第{N}款)?修改为[：:]")),
    ("replace_art", re.compile(rf"将刑法第{N}条{S}修改为[：:]")),
    ("del_para", re.compile(rf"删去刑法第{N}条{S}第{N}款")),
    ("del_art", re.compile(rf"删去刑法第{N}条{S}[。；]")),
    # 同一项里接着改同一条："原第二款作为第三款，修改为：……""增加一款作为第四款：……"
    ("ctx_replace_para", re.compile(rf"^原第{NUM}款作为第{N}款，修改为[：:]")),
    ("ctx_add_para", re.compile(rf"^增加[一二两]款作为第{N}款(?:、第{N}款)?[：:]")),
]
CTX = ("ctx_replace_para", "ctx_add_para")
RENUM = re.compile(rf"原第{N}项改为第{N}项")


@dataclass
class Op:
    kind: str
    n: int
    s: int
    p: int = 0              # 款或项
    p2: int = 0             # 第二个款
    new: list = field(default_factory=list)    # 增加的条：[(条, 之)]
    content: list = field(default_factory=list)
    text: str = ""          # 指令原文


def read_ops(path: Path) -> list[Op]:
    lines = _lines(docx_paragraphs(path)[0])
    ops: list[Op] = []
    i = 0
    while i < len(lines):
        line = lines[i]
        hit = None
        for kind, rx in PATTERNS:
            m = rx.search(line)
            if m:
                hit = (kind, m)
                break
        if not hit:
            i += 1
            continue
        kind, m = hit
        g = m.groups()
        if kind in CTX:            # 接着上一条指令的那一条
            prev = ops[-1]
            op = Op("replace_para" if kind == "ctx_replace_para" else "add_para", prev.n, prev.s, p=cn2int(g[0]),
                    p2=cn2int(g[1]) if len(g) > 1 and g[1] else 0, text=line)
        else:
            op = Op(kind, cn2int(g[0]), cn2int(g[1]) if g[1] else 0, text=line)
        if kind in CTX:
            pass
        elif kind in ("add_para_rewrite", "add_para", "replace_para"):
            op.p, op.p2 = cn2int(g[2]), cn2int(g[3]) if g[3] else 0
        elif kind in ("add_item", "replace_item", "del_para"):
            op.p = cn2int(g[2])
        elif kind == "add_art":
            op.new = [(cn2int(a), cn2int(b)) for a, b in re.findall(rf"第({NUM})条之({NUM})", g[2])]
        content, j = [], i + 1
        rest = line[m.end():]
        if kind not in ("del_para", "del_art"):
            if rest.startswith("“") or rest.strip():   # 1998 年的决定没加引号，内容直接跟在冒号后面
                content.append(rest)
            if not (content and ("”" in content[-1][-3:] or "”原第" in content[-1] or not content[-1].startswith("“"))):
                while j < len(lines) and lines[j].startswith("“"):
                    content.append(lines[j])
                    j += 1
                    if lines[j - 1].rstrip().endswith("”") or "”原第" in lines[j - 1]:
                        break
        clean = []
        for c in content:
            if "”原第" in c:
                c, tail = c.split("”原第", 1)
                rn = RENUM.search("原第" + tail)
                if rn:
                    op.p2 = cn2int(rn.group(2))     # 原第五项改为第六项：后面的项顺延
            c = c.removeprefix("“")
            c = c[:-2] + "。" if c.endswith("”。") else c.removesuffix("”")      # 修正案（九）有一处写成"处罚”。"
            # 修正案文本有几处用了半角标点，数据库的现行文本是全角；按全角记
            clean.append(c.replace(":", "：").replace(",", "，").replace(";", "；"))
        op.content = clean
        ops.append(op)
        i = j if content else i + 1
    return ops


INLINE_ITEMS = re.compile(rf"(?=[（(]{NUM}[）)])")


def to_paras(lines: list[str]) -> list[Para]:
    """引文各段 -> 款和项（与 parse.py 的规则相同：（一）开头的是项，1. 开头的是目）。
    修正案（四）把项和款写在同一段里（"……处罚：（一）……；（二）……"），拆开。"""
    split = []
    for line in lines:
        m = re.search(rf"：(?=[（(]一[）)])", line)
        if m:
            split.append(line[:m.end()])
            split += [x for x in INLINE_ITEMS.split(line[m.end():]) if x]
        else:
            split.append(line)
    paras: list[Para] = []
    for line in split:
        if ITEM_RE.match(line) and paras:
            paras[-1].items.append(line)
        elif SUBITEM_RE.match(line) and paras:
            if paras[-1].items:
                paras[-1].items[-1] += "\n" + line
            else:
                paras[-1].text += "\n" + line
        else:
            paras.append(Para(line))
    return paras


CN = "零一二三四五六七八九"


def small_cn(k: int) -> str:
    if k < 10:
        return CN[k]
    return ("" if k < 20 else CN[k // 10]) + "十" + (CN[k % 10] if k % 10 else "")


def relabel(item: str, k: int) -> str:
    """"（五）……" 改成第 k 项的编号。"""
    return re.sub(rf"^[（(]{NUM}[）)]", f"（{small_cn(k)}）", item)


class Amender:
    def __init__(self, articles: list[Article]):
        self.arts = copy.deepcopy(articles)

    def find(self, n: int, s: int) -> int:
        for k, a in enumerate(self.arts):
            if (a.num, a.suffix) == (n, s):
                return k
        raise KeyError(f"第{n}条之{s}")

    def apply(self, op: Op) -> None:
        k = self.find(op.n, op.s)
        a = self.arts[k]
        if op.kind in ("replace_art", "add_para_rewrite"):
            a.paras = to_paras(op.content)
        elif op.kind == "replace_para":
            hi = op.p2 or op.p
            a.paras[op.p - 1:hi] = to_paras(op.content)
        elif op.kind == "add_para":
            a.paras[op.p - 1:op.p - 1] = to_paras(op.content)
        elif op.kind == "del_para":
            del a.paras[op.p - 1]
        elif op.kind == "del_art":
            a.paras = [Para("（删去）")]
        elif op.kind in ("replace_item", "add_item"):
            para = next(p for p in a.paras if p.items)
            new = op.content[0]
            if op.kind == "replace_item":
                if not ITEM_RE.match(new):       # "将刑法第二百二十五条第三项修改为：“未经……”"：引文不带项号，沿用原来的
                    new = re.match(rf"^[（(]{NUM}[）)]", para.items[op.p - 1]).group(0) + new
                para.items[op.p - 1] = new
            else:
                if not ITEM_RE.match(new):       # 修正案（一）："增加一项，作为第三项：“未经……”"，引文不带项号
                    new = f"（{small_cn(op.p)}）" + new
                para.items.insert(op.p - 1, new)
                for j in range(op.p, len(para.items)):
                    para.items[j] = relabel(para.items[j], j + 1)
        elif op.kind == "add_art":
            if len(op.new) == 1:
                groups = [(op.new[0], op.content)]
            else:   # 引文里每条以"第X条之Y　"开头
                groups, cur = [], None
                for line in op.content:
                    m = ARTICLE_RE.match(line)
                    if m:
                        cur = ((cn2int(m.group(1)), cn2int(m.group(2)) if m.group(2) else 0), [m.group(3).strip()])
                        groups.append(cur)
                    elif cur:
                        cur[1].append(line)
            for off, ((n, s), lines) in enumerate(groups, 1):
                self.arts.insert(k + off, Article(n, s, list(a.path), to_paras(lines), a.source))
        else:
            raise ValueError(op.kind)


def fix_base(articles: list[Article]) -> list[str]:
    """数据库 2009 年版本自身的问题，改正并返回说明。"""
    notes = []
    for a in articles:
        if (a.num, a.suffix) == (126, 0) and len(a.paras) == 2 and a.paras[0].text.endswith("；") \
                and a.paras[1].text.startswith("情节特别严重"):
            a.paras = [Para(a.paras[0].text + a.paras[1].text, a.paras[1].items)]
            notes.append("第一百二十六条：数据库 2009 年版本把第一款从“情节特别严重的”处断成了两段，合成一款")
    return notes


def substitute(articles: list[Article], nums: tuple[int, ...], old: str, new: str) -> list[Article]:
    """把指定几条里的 old 换成 new（2009 年决定改的用词，往回推时反过来用）。"""
    out = copy.deepcopy(articles)
    for a in out:
        if a.num in nums and not a.suffix:
            for p in a.paras:
                p.text = p.text.replace(old, new)
                p.items = [x.replace(old, new) for x in p.items]
    return out
