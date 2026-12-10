"""从条文中抽取引用，并按"本法"的结构判断每一处引用能否解析。

支持的写法（覆盖民法典中出现的全部形式）：
  本法第N条 / 第N条（本法内）    本法第N条第P款 / 第N条第P款第I项 / 第N条第I项
  本法第N条至第M条               第P款第I项至第J项、或者第K项
  本条第P款 / 第P款（本条内）    前款 / 前两款 / 前三款（可接 第I项至第J项）
  前条 / 前条第P款 / 前条第I项    本法第N编、第M编               本章第N节
  《某法》第N条（外部引用，只记录不解析）
"""
from __future__ import annotations

import re
from dataclasses import dataclass, asdict

from .parse import NUM, cn2int, Article

# ---------------------------------------------------------------- 引用目标

@dataclass(frozen=True)
class Target:
    kind: str           # article | para | item | itemOfArticle | articleRange | book | section | external
    a: int = 0          # 条（或编号 / 章号）
    p: int = 0          # 款
    i: int = 0          # 项
    b: int = 0          # 范围终点 / 节号
    law: str = ""       # 外部引用的法律名
    s: int = 0          # "第X条之Y"的 Y

    def lean(self) -> str:
        a = art_id(self.a, self.s)
        k = self.kind
        if k == "article":
            return f".article {a}"
        if k == "para":
            return f".para {a} {self.p}"
        if k == "item":
            return f".item {a} {self.p} {self.i}"
        if k == "itemOfArticle":
            return f".itemOfArticle {a} {self.i}"
        if k == "articleRange":
            return f".articleRange {a} {art_id(self.b, 0)}"
        if k == "book":
            return f".book {self.a}"
        if k == "chapter":
            return f".chapter {self.a} {self.p}"
        if k == "section":
            return f".chapterSection {self.a} {self.p} {self.b}"
        raise ValueError(k)


def art_id(num: int, sfx: int) -> str:
    """Lean 里的条号：没有"之几"时直接写数字，否则写 ⟨条, 之几⟩。"""
    return str(num) if not sfx else f"⟨{num}, {sfx}⟩"


@dataclass
class Ref:
    from_article: int
    from_para: int
    from_item: int      # 0 表示出现在款的正文里
    text: str           # 原文片段
    kind: str           # absolute | relative | external
    target: Target
    start: int = 0      # 片段在该款/项文字中的位置
    end: int = 0
    from_suffix: int = 0


# ---------------------------------------------------------------- 词法

N = rf"({NUM})"
IT = r"[（(]?"   # 偶见"第(二)项"的写法
TI = r"[）)]?"
P_ITEMS = rf"第{IT}{N}{TI}项(?:至第{IT}{N}{TI}项)?((?:(?:、|或者|和|以及)第{IT}{NUM}{TI}项)*)"
MORE_ITEMS = re.compile(rf"(?:、|或者|和|以及)第{IT}({NUM}){TI}项")

RE_EXTERNAL = re.compile(rf"《([^》]+)》(?:[（(][^）)]*[）)])?第{N}条(?:之{NUM})?(?:第{NUM}款)?(?:{P_ITEMS})?")

RE_BOOK = re.compile(rf"本法第{N}编((?:、第{NUM}编)*)")
# 不带书名号的外部引用，如"依照刑法第二十条"：紧挨着"第"之前是另一部法律的简称
LAW_SUFFIX = re.compile(r"(法|法典|条例|办法|细则|解释)[）)]?的?$")   # "依据民法典第一千零五十二条"
DELIMS = re.compile(r".*(?:依照|按照|根据|违反|适用|依据|参照|以及|或者|和|及|与|、|，|；|：|（|\(|的|即|称|对|在|由|经)")


KNOWN_LAWS: set[str] = set()   # 已知法律、法规的简称（去掉"中华人民共和国"），由 set_known_laws 填入
DESIGNATORS = re.compile(rf"(?:(?:分则|总则)|第{NUM}[编章节]|[、，和及])+$")


def set_known_laws(names) -> None:
    """登记已知的法律、行政法规简称。"依照刑法第二十条""修改后商标法第四条"里紧挨着条号的
    是已知法律名时，按外部引用处理；"刑法分则第九章第三百九十八条"先去掉"分则第九章"再比。"""
    KNOWN_LAWS.clear()
    KNOWN_LAWS.update(n for n in names if len(n) >= 2 and n not in ("本法", "该法"))


def _known_law_before(prefix: str) -> bool:
    p = DESIGNATORS.sub("", re.sub(r"[）)]?的?$", "", prefix))
    return any(p[-n:] in KNOWN_LAWS for n in range(min(len(p), 40), 1, -1))


def _other_law_before(prefix: str) -> bool:
    if _known_law_before(prefix):
        return True
    if not LAW_SUFFIX.search(prefix):
        return False
    name = re.sub(r"[）)]?的?$", "", prefix)
    m = DELIMS.match(name)
    if m:
        name = name[m.end():]
    if len(name) < 2:
        return False
    # "本法""前款"之类不是外部法律
    return name != "依法" and not re.search(r"本|款|项|条(?!例)", name)


RE_SECTION = re.compile(rf"本章第{N}节(?:至第{N}节)?((?:、|和|以及|或者)第{NUM}节)*")
RE_THIS_ITEM = re.compile(rf"本(条|款){P_ITEMS}")   # 本条第一项（条下只有一款时）/ 本款第二项
SELF = r"本(?:法|条例|办法|规定|细则|解释|规则|决定)"   # 各类文件指称自己的方式
RE_CHAPTER = re.compile(rf"(?:本法第{N}编|本编|{SELF})第{N}章(?:第{N}节)?")  # 1 编(缺省=本编), 2 章, 3 节
RE_ART = re.compile(
    rf"({SELF})?第{N}条(?:之{N})?"          # 1 本法, 2 条, 3 之
    rf"(?:至第{N}条)?"                      # 4 范围终点
    rf"(?:第{N}款)?"                        # 5 款
    rf"(?:{P_ITEMS})?"                      # 6 项, 7 至项, 8 更多项
)
# "第一款第一项至第三项规定的财产或者第五项规定的……"：隔开的"第五项"沿用前面的条和款
RE_LONE_ITEM = re.compile(rf"第{N}项(?:至第{N}项)?")
# 其他法律的编、章、节："海商法第八章""民法典第二编第六章""宪法第三章第五节""刑法分则第四章、第五章"
RE_EXT_PART = re.compile(rf"第{N}编(?:第{N}章(?:第{N}节)?)?|第{N}章(?:第{N}节)?")
RE_PREV_ART = re.compile(rf"前条(?:第{N}款)?(?:{P_ITEMS})?")
RE_THIS_PARA = re.compile(rf"(本条)?第{N}款(?:{P_ITEMS})?")
RE_PREV_PARAS = re.compile(rf"前(两|三)?款(?:{P_ITEMS})?")
RE_MORE_BOOK = re.compile(rf"、第({NUM})编")


def _items(i1, i2, more) -> list[int]:
    if not i1:
        return []
    lo = cn2int(i1)
    hi = cn2int(i2) if i2 else lo
    out = list(range(lo, hi + 1))
    if more:
        out += [cn2int(x) for x in MORE_ITEMS.findall(more)]
    return out


# ---------------------------------------------------------------- 抽取

SEPS = {"、", "和", "或者", "以及", "及", "或", "，", "至"}   # "至"：本条例第八条第二款至第四款
# "本解释第二条第一款规定和第二款……"：中间隔着"规定""所列"也算接着前一个引用
CONT_GAP = re.compile(rf"^(?:规定的?|所列的?|第[（(]{NUM}[）)](?:[、和或][（(]{NUM}[）)])*项)(?:、|和|或者|以及|及|或|，)$")
MISSING_TIAO = re.compile(rf"第{NUM}$")   # "刑法第二百三十六第三款"：条号后漏了"条"字
RXS = [("ext", RE_EXTERNAL), ("chap", RE_CHAPTER), ("book", RE_BOOK), ("sec", RE_SECTION),
       ("thisitem", RE_THIS_ITEM),
       ("art", RE_ART), ("prevart", RE_PREV_ART), ("para", RE_THIS_PARA),
       ("prevparas", RE_PREV_PARAS), ("item", RE_LONE_ITEM), ("extpart", RE_EXT_PART)]


@dataclass
class _Last:
    end: int
    external: bool
    art: tuple[int, int] | None   # (条, 之几)
    para: int | None


def extract(article: Article, chapter_key: tuple[int, int] | None,
            book: int | None = None, max_article: int | None = None) -> list[Ref]:
    """按出现顺序扫描每一款、每一项的文字。

    "第二十二条第一款、第二款"里的"第二款"、"刑事诉讼法第十五条、第一百七十三条"里的
    "第一百七十三条"，都沿用前一个引用的条或法律（用顿号、"和"、"或者"连接时）。
    同一段里已经提到别的法律之后，不带"本法"的条号如果大于本文件的最大条号（max_article），
    只能是在说那部法律（"依据民法典第一百九十五条……再次出现第一百九十五条规定的事由"）。
    """
    refs: list[Ref] = []
    me = (article.num, article.suffix)
    prev_art = (article.num - 1, 0) if article.suffix == 0 else (article.num, article.suffix - 1)
    segs: list[tuple[int, int, str]] = []
    for k, para in enumerate(article.paras, 1):
        segs.append((k, 0, para.text))
        for j, it in enumerate(para.items, 1):
            segs.append((k, j, it))

    for k, j, text in segs:
        cands = sorted(((m.start(), -(m.end() - m.start()), pri, name, m)
                        for pri, (name, rx) in enumerate(RXS) for m in rx.finditer(text)),
                       key=lambda x: x[:3])
        claimed_to = -1
        last: _Last | None = None
        seen_external = False
        item_ctx: list[tuple[int, int, tuple[int, int], int]] = []  # 可供隔开的"第N项"沿用的 (结束位置, 条, 款)

        def add(m, kind, t):
            refs.append(Ref(article.num, k, j, m.group(0), kind, t, m.start(), m.end(), article.suffix))

        for start, _, _, name, m in cands:
            if start < claimed_to:
                continue
            gap = text[last.end:start] if last is not None else None
            cont = gap is not None and (gap in SEPS or bool(CONT_GAP.match(gap)) or (gap == "" and last.external))
            if (name in ("para", "prevparas", "item", "prevart") and
                    ((gap == "" and last.external) or text[max(0, start - 2):start] == "该条" and last and last.external
                     or MISSING_TIAO.search(text[max(0, start - 12):start]))):
                # "刑法第三百零七条之一前三款""该条第一款"（前面是外部条文）、"第二百三十六第三款"（漏了"条"）
                add(m, "external", Target("external", a=0, law="?接前文"))
                last = _Last(m.end(), True, None, None)
                seen_external = True
                claimed_to = m.end()
                continue
            if name == "ext":
                add(m, "external", Target("external", a=cn2int(m.group(2)), law=m.group(1)))
                last = _Last(m.end(), True, None, None)
                seen_external = True
            elif name == "chap":
                b = cn2int(m.group(1)) if m.group(1) else book
                if b is None:
                    continue
                kind = "absolute" if m.group(1) else "relative"
                c = cn2int(m.group(2))
                add(m, kind, Target("section", a=b, p=c, b=cn2int(m.group(3))) if m.group(3)
                    else Target("chapter", a=b, p=c))
                last = _Last(m.end(), False, None, None)
            elif name == "book":
                add(m, "absolute", Target("book", a=cn2int(m.group(1))))
                for x in RE_MORE_BOOK.findall(m.group(2) or ""):
                    add(m, "absolute", Target("book", a=cn2int(x)))
                last = _Last(m.end(), False, None, None)
            elif name == "sec":
                if not chapter_key:
                    continue
                lo = cn2int(m.group(1))
                hi = cn2int(m.group(2)) if m.group(2) else lo
                more = [cn2int(x) for x in re.findall(rf"第({NUM})节", m.group(0)[m.group(0).find("节") + 1:])]
                for n in sorted(set(range(lo, hi + 1)) | set(more)):
                    add(m, "relative", Target("section", a=chapter_key[0], p=chapter_key[1], b=n))
                last = _Last(m.end(), False, None, None)
            elif name == "thisitem":
                items = _items(m.group(2), m.group(3), m.group(4))
                for i in items:
                    add(m, "relative", Target("itemOfArticle", a=me[0], i=i, s=me[1]) if m.group(1) == "条"
                        else Target("item", a=me[0], p=k, i=i, s=me[1]))
                last = _Last(m.end(), False, me, None if m.group(1) == "条" else k)
            elif name == "art":
                a = cn2int(m.group(2))
                sfx = cn2int(m.group(3)) if m.group(3) else 0
                bare = not m.group(1)
                if bare and ((cont and last.external) or
                             _other_law_before(text[max(0, start - 22):start]) or
                             (seen_external and max_article is not None and a > max_article)):
                    add(m, "external", Target("external", a=a, law="?"))
                    last = _Last(m.end(), True, None, None)
                    seen_external = True
                    claimed_to = m.end()
                    continue
                items = _items(m.group(6), m.group(7), m.group(8))
                p = cn2int(m.group(5)) if m.group(5) else None
                if m.group(4):
                    add(m, "absolute", Target("articleRange", a=a, b=cn2int(m.group(4))))
                elif p:
                    for t in ([Target("item", a=a, p=p, i=i, s=sfx) for i in items]
                              or [Target("para", a=a, p=p, s=sfx)]):
                        add(m, "absolute", t)
                    if items:
                        item_ctx.append((m.end(), (a, sfx), p))
                elif items:
                    for i in items:
                        add(m, "absolute", Target("itemOfArticle", a=a, i=i, s=sfx))
                else:
                    add(m, "absolute", Target("article", a=a, s=sfx))
                last = _Last(m.end(), False, (a, sfx), p)
            elif name == "prevart":
                a, sfx = prev_art
                items = _items(m.group(2), m.group(3), m.group(4))
                p = cn2int(m.group(1)) if m.group(1) else None
                if p:
                    ts = [Target("item", a=a, p=p, i=i, s=sfx) for i in items] or [Target("para", a=a, p=p, s=sfx)]
                elif items:
                    ts = [Target("itemOfArticle", a=a, i=i, s=sfx) for i in items]
                else:
                    ts = [Target("article", a=a, s=sfx)]
                for t in ts:
                    add(m, "relative", t)
                last = _Last(m.end(), False, (a, sfx), p)
            elif name == "para":
                p = cn2int(m.group(2))
                items = _items(m.group(3), m.group(4), m.group(5))
                if not m.group(1) and cont and last.external:
                    add(m, "external", Target("external", a=p, law="?款"))
                    last = _Last(m.end(), True, None, None)
                    claimed_to = m.end()
                    continue
                art, kind = me, "relative"
                if not m.group(1) and text[max(0, start - 2):start] == "该条" and last and last.art:
                    art, kind = last.art, "absolute"   # "第五条……该条第二款"
                elif not m.group(1) and cont and last.art and last.art != me:
                    art, kind = last.art, "absolute"   # "第二十二条第一款、第二款"
                for t in ([Target("item", a=art[0], p=p, i=i, s=art[1]) for i in items]
                          or [Target("para", a=art[0], p=p, s=art[1])]):
                    add(m, kind, t)
                last = _Last(m.end(), False, art, p)
            elif name == "prevparas":
                n = {"两": 2, "三": 3}.get(m.group(1) or "", 1)
                items = _items(m.group(2), m.group(3), m.group(4))
                if items:  # "前款第三项至第五项"：只能指紧邻的前一款
                    for i in items:
                        add(m, "relative", Target("item", a=me[0], p=k - 1, i=i, s=me[1]))
                    item_ctx.append((m.end(), me, k - 1))
                else:
                    for d in range(n, 0, -1):
                        add(m, "relative", Target("para", a=me[0], p=k - d, s=me[1]))
                last = _Last(m.end(), False, me, k - 1)
            elif name == "item":
                prev = [c for c in item_ctx if c[0] <= start]
                lo = cn2int(m.group(1))
                hi = cn2int(m.group(2)) if m.group(2) else lo
                if prev:
                    _, art, p = prev[-1]
                elif j > 0:
                    # 项里说"第一项、第二项"，指同一款的其他项（"数量虽未分别达到第一项、第二项规定标准"）
                    art, p = me, k
                else:
                    continue
                for i in range(lo, hi + 1):
                    add(m, "relative", Target("item", a=art[0], p=p, i=i, s=art[1]))
                last = _Last(m.end(), False, art, p)
            elif name == "extpart":
                if not ((cont and last.external) or _other_law_before(text[max(0, start - 22):start])):
                    continue
                add(m, "external", Target("external", a=0, law="?部分"))
                last = _Last(m.end(), True, None, None)
                seen_external = True
            claimed_to = m.end()
    return refs


# ---------------------------------------------------------------- 解析（与 Lean 中 Target.resolves 一一对应）

def resolves(t: Target, shapes: dict[tuple[int, int], list[int]], books: int,
             sections: dict[tuple[int, int], int]) -> bool:
    s = shapes.get((t.a, t.s))
    if t.kind == "article":
        return s is not None
    if t.kind == "para":
        return s is not None and 0 < t.p <= len(s)
    if t.kind == "item":
        return s is not None and 0 < t.p <= len(s) and 0 < t.i <= s[t.p - 1]
    if t.kind == "itemOfArticle":
        with_items = [n for n in (s or []) if n]
        return len(with_items) == 1 and 0 < t.i <= with_items[0]
    if t.kind == "articleRange":
        return t.a <= t.b and (t.a, 0) in shapes and (t.b, 0) in shapes
    if t.kind == "book":
        return 0 < t.a <= books
    if t.kind == "chapter":
        return (t.a, t.p) in sections
    if t.kind == "section":
        return 0 < t.b <= sections.get((t.a, t.p), 0)
    raise ValueError(t.kind)


def leftovers(article: Article, refs: list[Ref]) -> list[str]:
    """抽取器没覆盖到的"第X条/款/项/编/节"写法，用来检查抽取是否完整。"""
    out = []
    pat = re.compile(rf"第{NUM}[条款项编章节]")
    segs = []
    for k, para in enumerate(article.paras, 1):
        segs.append((k, 0, para.text))
        segs += [(k, j, it) for j, it in enumerate(para.items, 1)]
    for k, j, text in segs:
        covered = set()
        for r in refs:
            if (r.from_article, r.from_suffix) == (article.num, article.suffix) and r.from_para == k and r.from_item == j:
                covered.update(range(r.start, r.end))
        for m in pat.finditer(text):
            if m.start() not in covered:
                out.append(text[max(0, m.start() - 8): m.end() + 8])
    return out


def as_dict(r: Ref) -> dict:
    d = asdict(r)
    t = asdict(r.target)
    keep = {"article": "a s", "para": "a p s", "item": "a p i s", "itemOfArticle": "a i s",
            "articleRange": "a b", "book": "a", "chapter": "a p", "section": "a p b",
            "external": "a law"}[r.target.kind].split()
    d["target"] = {"kind": t["kind"], **{k: t[k] for k in keep if k != "s" or t[k]}}
    return d
