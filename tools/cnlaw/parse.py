"""解析中国法律 Markdown 文本（LawRefBook 格式；官方 docx 先由 official.py 转成同样的格式）为结构化数据。

结构层级：编（文件）/ 分编 / 章 / 节 —— 条 —— 款 —— 项。
款：条文下每个非"项"段落；项：以"（一）"等开头的段落，归属于它前面最近的款。
"""
from __future__ import annotations

import re
from dataclasses import dataclass, field
from pathlib import Path

CN_DIGITS = {"零": 0, "〇": 0, "一": 1, "二": 2, "两": 2, "三": 3, "四": 4,
             "五": 5, "六": 6, "七": 7, "八": 8, "九": 9}
CN_UNITS = {"十": 10, "百": 100, "千": 1000}
NUM = r"[零〇一二两三四五六七八九十百千]+"


def cn2int(s: str) -> int:
    """一千一百二十七 -> 1127，十二 -> 12，一千零六十三 -> 1063。"""
    total, cur = 0, 0
    for ch in s:
        if ch in CN_DIGITS:
            cur = CN_DIGITS[ch]
        elif ch in CN_UNITS:
            total += (cur or 1) * CN_UNITS[ch]
            cur = 0
        else:
            raise ValueError(f"不是中文数字: {s!r}")
    return total + cur


ARTICLE_RE = re.compile(rf"^第({NUM})条(?:之({NUM}))?[\s　]+(.*)$")
ITEM_RE = re.compile(rf"^[（(]({NUM})[）)]")          # 项：（一）或 (一)
SUBITEM_RE = re.compile(r"^(?:\d+[\.．、]|[（(]\d+[）)]|[⒈-⒛①-⑳])")  # 目：1. (1) ⒈ ①，属于它前面的项
HEADING_RE = re.compile(r"^(#+)\s*(.*)$")
HEAD_KIND_RE = re.compile(rf"^第({NUM})(分编|编|章|节)")


@dataclass
class Para:
    text: str
    items: list[str] = field(default_factory=list)


@dataclass
class Article:
    num: int
    suffix: int  # "第X条之一" 的"一"，没有则为 0
    path: list[str]  # 标题路径，如 ["第二章  法定继承"]
    paras: list[Para]
    source: str  # 来源文件

    @property
    def shape(self) -> list[int]:
        return [len(p.items) for p in self.paras]

    @property
    def label(self) -> str:
        return f"{self.num}" + (f"之{self.suffix}" if self.suffix else "")


@dataclass
class Book:
    title: str
    subtitle: str
    meta: list[str]
    headings: list[tuple[int, str]]  # (level, text)
    articles: list[Article]
    source: str


EMBEDDED_ARTICLE_RE = re.compile(rf"[ \u3000]+(?=第({NUM})条[ \u3000])")


def _split_embedded(lines: list[str]) -> list[str]:
    """少数文件把好几条挤在一行里（"第一条 …… 第二条 ……"）。
    只在"空格 + 第N条 + 空格"且 N 正好是下一条的条号时拆开，避免误拆正文里的引用。"""
    out, last = [], 0
    for line in lines:
        m0 = ARTICLE_RE.match(line.strip())
        if m0 and not m0.group(2):
            last = cn2int(m0.group(1))
        pieces, start = [], 0
        for m in EMBEDDED_ARTICLE_RE.finditer(line):
            n = cn2int(m.group(1))
            if last and n == last + 1:
                pieces.append(line[start:m.start()])
                start = m.end()
                last = n
        pieces.append(line[start:])
        for piece in pieces:
            out.extend(_split_items(piece) if len(pieces) > 1 else [piece])
    return out


def _split_items(piece: str) -> list[str]:
    """挤在一行里的条文，其中的"（一）……；（二）……"也拆成单独的项。"""
    parts = re.split(rf"[ \u3000]+(?=[（(]{NUM}[）)])|(?<=[。；：])[ \u3000]+", piece)
    return [x for x in parts if x]


def normalize_heading(text: str) -> str:
    """"第二章\u2002\u2002自然人" -> "第二章 自然人"；"第四章  肖 像 权" -> "第四章 肖像权"。"""
    text = re.sub(r"[\s\u2002\u3000]+", " ", text).strip()
    m = HEAD_KIND_RE.match(text)
    if m:
        rest = text[m.end():].replace(" ", "")
        return f"{m.group(0)} {rest}" if rest else m.group(0)
    return re.sub(r"(?<=[\u4e00-\u9fff]) (?=[\u4e00-\u9fff])", "", text)


def parse_file(path: Path) -> Book:
    return parse_text(path.read_text(encoding="utf-8"), path.name)


def parse_text(text: str, name: str) -> Book:
    lines = _split_embedded(text.splitlines())
    try:
        end = next(i for i, l in enumerate(lines) if "INFO END" in l)
    except StopIteration:
        end = -1
    head = [l.strip() for l in lines[: end if end >= 0 else 0] if l.strip()]
    titles = [h.lstrip("#").strip() for h in head if h.startswith("#")]
    meta = [h for h in head if not h.startswith("#") and not h.startswith("<!--")]
    title = titles[0] if titles else Path(name).stem
    subtitle = titles[1] if len(titles) > 1 else ""

    stack: dict[int, str] = {}
    headings: list[tuple[int, str]] = []
    articles: list[Article] = []
    cur: Article | None = None
    body = [l.strip() for l in lines[end + 1:]]
    for idx, line in enumerate(body):
        if not line or line.startswith("<!--"):
            continue
        if line.startswith("\x01"):      # 引文（official.QUOTED）：接在当前这一条后面，作为新的一款
            if cur is not None:
                cur.paras.append(Para(line[1:]))
            continue
        m = HEADING_RE.match(line)
        if m:
            level = len(m.group(1))
            text = normalize_heading(m.group(2))
            if not text:
                continue
            stack = {k: v for k, v in stack.items() if k < level}
            stack[level] = text
            headings.append((level, text))
            cur = None
            continue
        m = ARTICLE_RE.match(line)
        if m:
            num = cn2int(m.group(1))
            suffix = cn2int(m.group(2)) if m.group(2) else 0
            path_ = [stack[k] for k in sorted(stack)]
            cur = Article(num, suffix, path_, [Para(m.group(3).strip())], name)
            articles.append(cur)
            continue
        if cur is None:
            continue  # 章节标题下、第一条之前的说明文字（极少见）
        nxt = next((x for x in body[idx + 1:] if x), "")
        if ITEM_RE.match(line):
            cur.paras[-1].items.append(line)
        elif cur.paras[-1].items and (line.startswith("本项") or
                                      (line.endswith("；") and ITEM_RE.match(nxt))):
            # 项里的第二段："（一）……。\n受送达人不在大陆居住……；\n（二）……"、"本项规定的案件……"
            cur.paras[-1].items[-1] += "\n" + line
        elif SUBITEM_RE.match(line):
            if cur.paras[-1].items:
                cur.paras[-1].items[-1] += "\n" + line
            else:
                cur.paras[-1].text += "\n" + line
        else:
            cur.paras.append(Para(line))
    return Book(title, subtitle, meta, headings, articles, name)


def chapters_of(book: Book) -> list[tuple[str, int, list[int]]]:
    """返回 [(kind, n, ...)]：本编各章（及其节数）。只用于"本章第N节"之类的引用检查。"""
    out = []
    for _, text in book.headings:
        m = HEAD_KIND_RE.match(text)
        if m:
            out.append((m.group(2), cn2int(m.group(1)), text))
    return out
