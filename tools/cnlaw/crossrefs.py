"""法律之间的引用："依照刑法第二十条""《中华人民共和国民事诉讼法》第一百二十二条第一款"。

抽取器（refs.extract）把这类引用记成 external，只记位置和原文。这里再做两步：
  1. 认出被引的是哪部法律、哪一条（款、项）；
  2. 在数据库现行文件里找到这部法律，看它的现行文本里有没有这一条（款、项）。

认不出、不能查的单独归类：引的是已废止的法律、数据库现行文件里没有的名字、"修改前的""原"某法
（说的是旧版本），以及没认出法律名或条号的写法。
"""
from __future__ import annotations

import re
from dataclasses import dataclass, field

from .parse import NUM, cn2int
from .refs import N, P_ITEMS, Ref, Target, resolves, _items
from .repealed import short_name

# 引用里的条款项："第N条(之M)(至第K条)(第P款)(第I项…)"
RE_TARGET = re.compile(rf"第{N}条(?:之{N})?(?:至第{N}条)?(?:第{N}款)?(?:{P_ITEMS})?")
RE_PARA_ONLY = re.compile(rf"^(?:该条)?第{N}款(?:{P_ITEMS})?")
RE_FIRST_PARAS = re.compile(r"^前(两|三|四)?款")
RE_ITEM_ONLY = re.compile(rf"^(?:{P_ITEMS})")
OLD = re.compile(r"(修改前|修正前|修订前|原|旧)(的)?[《]?$")
TAIL = re.compile(rf"(?:[）)]?的?)$")
YEAR_NOTE = re.compile(r"（\d{4}年[^）]*）$")
DESIGNATORS = re.compile(rf"(?:(?:分则|总则)|第{NUM}[编章节]|[、，和及])+$")


def norm(name: str) -> str:
    """比较法律名时去掉"中华人民共和国"、空格，统一括号。"""
    return (short_name(name).replace("(", "（").replace(")", "）").replace("〈", "《").replace("〉", "》")
            .replace("<", "《").replace(">", "》").strip())


@dataclass
class XRef:
    ref: Ref                    # 出处（引用方文件里的位置和原文）
    law: str                    # 原文里的法律名
    status: str                 # ok | missing | repealed | not_in_db | old_version | no_articles | unparsed
    target: Target | None = None
    cited: object | None = None  # 被引文件（flk_corpus.Entry）
    note: str = ""


@dataclass
class Library:
    """数据库现行文件和已废止的标题，用来认法律名。"""
    current: dict = field(default_factory=dict)   # 规范名 -> [Entry]
    repealed: set = field(default_factory=set)
    names: set = field(default_factory=set)       # 全部规范名，用来在前文里找最长的法律名
    suffixes: dict = field(default_factory=dict)  # 名字的真后缀 -> 以它结尾的名字（认没定义过的简称）

    @classmethod
    def build(cls, entries, repealed_titles) -> "Library":
        lib = cls()
        for e in entries:
            lib.current.setdefault(norm(e.title), []).append(e)
            base = YEAR_NOTE.sub("", norm(e.title))   # "宪法（2018年修正文本）"也叫"宪法"
            if base != norm(e.title):
                lib.current.setdefault(base, []).append(e)
        lib.repealed = {norm(t) for t in repealed_titles} - set(lib.current)
        lib.names = set(lib.current) | lib.repealed
        for n in lib.names:
            for i in range(1, len(n)):
                lib.suffixes.setdefault(n[i:], set()).add(n)
        return lib

    def version(self, name: str, citing) -> object | None:
        """同名的现行文件有两个版本时（一个有效、一个尚未生效），取引用方施行时已经有效的那个。"""
        vs = next((self.current[k] for k in (norm(name), "最高人民法院" + norm(name), "最高人民检察院" + norm(name))
                   if k in self.current), None)
        if not vs:
            return None
        when = citing.effective or citing.published
        ok = [v for v in vs if v.status == "有效"] or vs
        before = [v for v in ok if (v.effective or v.published) <= when] or ok
        return max(before, key=lambda v: v.effective or v.published)


def law_before(prefix: str, names, suffixes: dict | None = None, mentioned: set | None = None) -> tuple[str, bool] | None:
    """条号前面紧挨着的法律名（"依照刑法""修改后商标法""民法典分则第三编"）。返回 (名字, 是否旧版本)。
    "调解仲裁法第四十七条"：最长的已知名是"仲裁法"，但"调解仲裁法"是更长的法律名的结尾（劳动争议调解仲裁法、
    农村土地承包经营纠纷调解仲裁法），是没定义过的简称：只有一个候选、或者只有一个候选在本文件里用书名号写过全称时
    取它，否则返回空名（认不出）。"""
    p = DESIGNATORS.sub("", TAIL.sub("", prefix))
    for n in range(min(len(p), 60), 1, -1):
        name = p[-n:]
        if name not in names:
            continue
        rest = p[:-n].removesuffix("中华人民共和国")
        old = bool(OLD.search(rest))
        if suffixes and rest == p[:-n]:
            for k in range(min(len(rest), 8), 0, -1):
                longer = suffixes.get(rest[-k:] + name, set()) - {rest[-k:] + name}
                if len(longer) > 1 and mentioned:
                    longer = (longer & mentioned) or longer
                if longer:
                    return (next(iter(longer)) if len(longer) == 1 else ""), old
        return name, old
    return None


RE_ALIAS = re.compile(r"《([^》]+)》[（(](?:以下简称|以下称|简称)[“\"]?([^”\"）)，、]{2,20})[”\"]?[）)]")


def mentioned_laws(texts) -> set[str]:
    """文件里用书名号写过全称的法律（规范名）。"""
    return {norm(m) for t in texts for m in re.findall(r"《([^》]+)》", t)}


def aliases(texts) -> dict[str, str]:
    """文件里自己定义的简称："《中华人民共和国税收征收管理法》（以下简称税收征管法）"。"""
    out = {}
    for t in texts:
        for m in RE_ALIAS.finditer(t):
            if not re.match(r"本|该", m.group(2)):
                out[m.group(2)] = m.group(1)
    return out


RE_PART = re.compile(rf"^(?:第{N}编)?(?:第{N}章)?(?:第{N}节)?$")


def part_targets(text: str, hint: int | None) -> list[Target]:
    """其他法律的编、章、节："第二编第六章""第三章第五节""第八章""第一编"。hint 是前面"分则""总则"给出的编；
    都没有时编号记为 0，查找时再看被引法律哪一编有这一章。"""
    m = RE_PART.match(text)
    if not m or not any(m.groups()):
        return []
    b = cn2int(m.group(1)) if m.group(1) else (hint or 0)
    if not m.group(2):
        return [Target("book", a=b)] if m.group(1) and not m.group(3) else []
    c = cn2int(m.group(2))
    return [Target("section", a=b, p=c, b=cn2int(m.group(3)))] if m.group(3) else [Target("chapter", a=b, p=c)]


def targets(text: str) -> list[Target]:
    """从"第N条…"里读出目标；一处引用列了几项就有几个目标。"""
    m = RE_TARGET.search(text)
    if not m:
        return []
    a = cn2int(m.group(1))
    s = cn2int(m.group(2)) if m.group(2) else 0
    if m.group(3):
        return [Target("articleRange", a=a, b=cn2int(m.group(3)))]
    p = cn2int(m.group(4)) if m.group(4) else 0
    items = _items(m.group(5), m.group(6), m.group(7))
    if p:
        return [Target("item", a=a, p=p, i=i, s=s) for i in items] or [Target("para", a=a, p=p, s=s)]
    if items:
        return [Target("itemOfArticle", a=a, i=i, s=s) for i in items]
    return [Target("article", a=a, s=s)]


def resolve(citing, refs: list[Ref], segments: dict, lib: Library, docs: dict,
            extra: dict[str, str] | None = None, mentioned: set | None = None) -> list[XRef]:
    """citing：引用方 Entry；refs：它的全部引用（只看 external）；segments[(条, 之, 款, 项)] = 文字；
    docs[bbbs] = 被引文件的 Doc（有 shapes、n_books、sections）；extra：文件自己定义的简称 -> 全称。"""
    extra = extra or {}
    names = lib.names | set(extra)
    out: list[XRef] = []
    by_seg: dict = {}
    for r in refs:
        if r.kind == "external":
            by_seg.setdefault((r.from_article, r.from_suffix, r.from_para, r.from_item), []).append(r)
    for key, rs in by_seg.items():
        text = segments[key]
        law, old = None, False        # 这一段里最近提到的法律
        last_art: Target | None = None
        hint = None                   # "分则""总则"
        for r in sorted(rs, key=lambda r: r.start):
            ts: list[Target] = []
            if r.target.law == "?部分":
                before = TAIL.sub("", text[max(0, r.start - 40):r.start])
                found = law_before(before, names, lib.suffixes, mentioned)
                if found:
                    law, old = found
                    law = extra.get(law, law) or None
                    hint = 2 if before.endswith("分则") else 1 if before.endswith("总则") else None
                ts = part_targets(r.text, hint)
            elif r.text.startswith("《"):
                law = r.target.law
                old = bool(OLD.search(text[max(0, r.start - 4):r.start]))
                ts = targets(r.text)
            elif r.text.startswith("第") and RE_TARGET.match(r.text):
                found = law_before(text[max(0, r.start - 40):r.start], names, lib.suffixes, mentioned)
                if found:
                    law, old = found
                    law = extra.get(law, law) or None
                ts = targets(r.text)
            else:
                # "第二款""该条第一款""前三款""第三项"：接着前面那一条
                m = RE_PARA_ONLY.match(r.text)
                if m and last_art is not None:
                    p = cn2int(m.group(1))
                    items = _items(m.group(2), m.group(3), m.group(4))
                    ts = ([Target("item", a=last_art.a, p=p, i=i, s=last_art.s) for i in items]
                          or [Target("para", a=last_art.a, p=p, s=last_art.s)])
                elif (m := RE_FIRST_PARAS.match(r.text)) and last_art is not None:
                    n = {"两": 2, "三": 3, "四": 4}.get(m.group(1) or "", 1)
                    ts = [Target("para", a=last_art.a, p=p, s=last_art.s) for p in range(1, n + 1)]
                elif (m := RE_ITEM_ONLY.match(r.text)) and last_art is not None:
                    ts = [Target("itemOfArticle", a=last_art.a, i=i, s=last_art.s)
                          for i in _items(m.group(1), m.group(2), m.group(3))]
            if not ts or law is None:
                out.append(XRef(r, law or "", "unparsed", note="没认出法律名或条号"))
                continue
            if ts[0].kind in ("article", "para", "item", "itemOfArticle"):
                last_art = ts[0]
            cited = lib.version(law, citing)
            if cited is not None and cited.bbbs in docs and ts[0].kind in ("chapter", "section") and ts[0].a == 0:
                # 没写哪一编："刑法第六章"。被引法律只有一编有这一章时就是它；几编都有（刑法第三章）就认不出
                books = sorted({b for b, c in docs[cited.bbbs].sections if c == ts[0].p}) or [1]
                if len(books) > 1:
                    out.append(XRef(r, law, "unparsed", note="没说是哪一编的章"))
                    continue
                ts = [Target(t.kind, a=books[0], p=t.p, b=t.b) for t in ts]
            for t in ts:
                x = XRef(r, law, "", t, cited)
                if old:
                    x.status, x.note = "old_version", "说的是修改前的版本"
                elif cited is None:
                    x.status = "repealed" if norm(law) in lib.repealed else "not_in_db"
                elif cited.bbbs == citing.bbbs:
                    x.status, x.note = "unparsed", "法律名就是本文件"
                elif not docs[cited.bbbs].articles:
                    x.status = "no_articles"
                else:
                    d = docs[cited.bbbs]
                    x.status = "ok" if resolves(t, d.shapes, d.n_books, d.sections) else "missing"
                out.append(x)
    return out
