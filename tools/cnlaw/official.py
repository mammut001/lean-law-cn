"""读入国家法律法规数据库（flk.npc.gov.cn）的官方文本。

数据库详情页"下载"给出的 Word 文件（docx；少数是旧的 .doc，先用 LibreOffice 转成 docx）。
这里把段落转成和 LawRefBook 相同的 Markdown 结构，再交给 parse.parse_text，
所以后面的条、款、项切分和引用抽取与语料完全一样。

docx 的版式：标题（可能分成几行）、题注（"（……通过……修正）"）、目录、正文、附件。
- 目录里的标题在正文里会再出现一次，正文从目录第一项第二次出现的地方开始；
- 段落内的手动换行：标题、题注里的换行直接接上，正文里的换行当作分段；
- 表格不算条文（税目税额表之类都在附件里），单独计数；
- "附件一""附：××表"之后是附件，不再归入最后一条；
- 少数文件条号后面没有空格（"第八十一条公开审理案件时……"），或者空格错放在"条"字前面
  （"第二百七十一　条法庭……"）：只在条号正好是上一条加一时改正，记在 layout_fixes；
- 司法解释常把公告、修改决定放在前面，后面再重复一遍标题和正文：正文从标题最后一次出现处开始。
民法典这类分编的法律，split_books=True 时按"第X编"和"附则"切成几份。
"""
from __future__ import annotations

import hashlib
import json
import re
import subprocess
import tempfile
import zipfile
import xml.etree.ElementTree as ET
from dataclasses import dataclass, field
from pathlib import Path

from .parse import parse_text, normalize_heading, cn2int, ARTICLE_RE, HEAD_KIND_RE, NUM, Book

W = "{http://schemas.openxmlformats.org/wordprocessingml/2006/main}"
ART_NOSEP = re.compile(rf"^第({NUM})条(?!之)(?=[^\s\u3000的、，。；：])")
ART_SPLIT = re.compile(rf"^第({NUM})[\s\u3000]+条")          # "第二百七十一　条法庭对证据有疑问的……"
NOT_ARTICLE_START = ("规定", "第", "至", "和", "或", "增加", "修改", "删除", "删去", "中", "的", "后", "前", "所")
APPENDIX_RE = re.compile(r"^附(?:件|表|录)[一二三四五六七八九十\d]*(?:[：:\s　].*)?$|^附[：:]")


def _docx_bytes(path: Path) -> bytes:
    """docx 的 document.xml；旧格式 .doc 先用 LibreOffice 转换。"""
    try:
        with zipfile.ZipFile(path) as z:
            return z.read("word/document.xml")
    except (zipfile.BadZipFile, KeyError):
        pass
    cache = path.with_name(path.stem + ".converted.docx")   # 转换结果缓存在旁边，不进清单
    if not cache.exists():
        with tempfile.TemporaryDirectory() as tmp:
            src = Path(tmp) / "in.doc"
            src.write_bytes(path.read_bytes())
            subprocess.run(["soffice", "--headless", "--convert-to", "docx", "--outdir", tmp, str(src)],
                           check=True, capture_output=True, timeout=180)
            cache.write_bytes((Path(tmp) / "in.docx").read_bytes())
    with zipfile.ZipFile(cache) as z:
        return z.read("word/document.xml")


def _para_text(p) -> str:
    buf = []
    for el in p.iter():
        if el.tag == W + "t":
            buf.append(el.text or "")
        elif el.tag == W + "tab":
            buf.append("\t")
        elif el.tag in (W + "br", W + "cr"):
            buf.append("\n")
    return "".join(buf)


def docx_paragraphs(path: Path) -> tuple[list[str], int]:
    """正文段落（按出现顺序，段内换行保留为 \\n）和表格个数。表格里的文字不计入段落。"""
    root = ET.fromstring(_docx_bytes(path))
    body = root.find(W + "body")
    out, tables = [], 0

    def walk(node):
        nonlocal tables
        for ch in node:
            if ch.tag == W + "p":
                out.append(_para_text(ch))
            elif ch.tag == W + "tbl":
                tables += 1
            elif ch.tag == W + "sdt":
                walk(ch.find(W + "sdtContent") or [])
    walk(body)
    return out, tables


def _key(line: str) -> str:
    return normalize_heading(line).replace(" ", "")


def _heading(line: str) -> tuple[str, str] | None:
    """正文里的标题行 -> (种类, 规范化后的标题)；种类是 编/分编/章/节/附则。"""
    if ARTICLE_RE.match(line) or len(line) > 40 or line.endswith(("。", "；", "：", "，")):
        return None
    text = normalize_heading(line)
    if text.replace(" ", "") == "附则":
        return "附则", "附则"
    m = HEAD_KIND_RE.match(text)
    return (m.group(2), text) if m else None


def _lines(paras: list[str]) -> list[str]:
    """段内换行：标题、题注接上；其余拆成几段。"""
    out = []
    for p in paras:
        if "\n" not in p:
            out.append(p.strip())
            continue
        parts = [x.strip() for x in p.split("\n")]
        joined = "".join(parts)
        if _heading(parts[0]) or joined.startswith("（") or (parts[0] and not re.search(r"[。；：]$", parts[0])
                                                              and len(joined) <= 80 and not ARTICLE_RE.match(joined)
                                                              and len(out) < 6):
            out.append(joined)       # 标题、题注、开头几行的长标题
        else:
            out.extend(parts)
    return [l for l in out if l]


@dataclass
class Official:
    title: str
    meta: list[str]
    books: list[Book]                  # 不分编（或 split_books=False）时只有一份
    preamble: list[str] = field(default_factory=list)   # 正文里第一条之前的文字（序言、公告、不分条的决定全文）
    appendix: list[str] = field(default_factory=list)   # 附件
    tables: int = 0
    layout_fixes: list[tuple[str, str]] = field(default_factory=list)   # (条号, 改了什么)


def read_docx(path: Path, title: str | None = None, split_books: bool = True) -> Official:
    paras, tables = docx_paragraphs(path)
    lines = _lines(paras)
    i = 0
    if title:                                  # 标题可能分成几行：拼到和数据库标题一致为止
        want, acc = title.replace(" ", "").replace("　", ""), ""
        while i < len(lines) and want.startswith(acc + lines[i].replace(" ", "")) and acc != want:
            acc += lines[i].replace(" ", "")
            i += 1
        if acc != want:
            i = 1
    else:
        title = lines[0]
        i = 1
    # 标题在后面又完整出现（公告、修改决定之后重新公布全文）：从最后一次出现之后开始
    want = title.replace(" ", "").replace("\u3000", "")
    for s in range(len(lines) - 1, i - 1, -1):
        acc, e = "", s
        while e < len(lines) and len(acc) < len(want) and want.startswith(acc + lines[e].replace(" ", "")):
            acc += lines[e].replace(" ", "")
            e += 1
        if acc == want and e > i:
            i = e
            break
    else:
        # "附：\n关于巡回法庭审理案件若干问题的规定\n（……）"：修改决定后面附上重新公布的全文，标题去掉了发文机关
        for s in range(i, len(lines) - 1):
            if APPENDIX_RE.match(lines[s]):
                acc, e = "", s + 1
                while e < len(lines) and want.endswith(acc + lines[e].replace(" ", "")) and len(acc) < len(want):
                    acc = acc + lines[e].replace(" ", "")
                    e += 1
                if len(acc) >= 8 and want.endswith(acc):
                    i = e
                    break
    meta = []
    while i < len(lines) and lines[i].startswith("（") and not ARTICLE_RE.match(lines[i]):
        meta.append(lines[i])
        i += 1
    if i < len(lines) and _key(lines[i]) == "目录":
        # 正文从目录第一项第二次出现处开始；若在那之前已经出现条文（第一条写在第一章之前），从条文开始
        first = _key(lines[i + 1])
        j = i + 2
        while j < len(lines) and _key(lines[j]) != first and not ARTICLE_RE.match(lines[j]):
            j += 1
        i = j if j < len(lines) else i + 1

    body = lines[i:]
    fixes, last = [], 0
    for k, line in enumerate(body):
        m = ARTICLE_RE.match(line)
        if m:
            last = cn2int(m.group(1)) if not m.group(2) else last
            continue
        m = ART_NOSEP.match(line)
        if m and cn2int(m.group(1)) == last + 1 and not line[m.end():].startswith(NOT_ARTICLE_START):
            body[k] = line[:m.end()] + "\u3000" + line[m.end():]
            fixes.append((f"第{m.group(1)}条", "条号后面没有空格，生成时补上"))
            last += 1
            continue
        m = ART_SPLIT.match(line)
        if m and cn2int(m.group(1)) == last + 1:
            body[k] = f"第{m.group(1)}条\u3000" + line[m.end():]
            fixes.append((f"第{m.group(1)}条", "空格在\"条\"字前面（\"第N　条\"），生成时改正"))
            last += 1
    appendix: list[str] = []
    for k, line in enumerate(body):
        if APPENDIX_RE.match(line):
            body, appendix = body[:k], body[k:]
            break

    split = split_books and any((h := _heading(l)) and h[0] == "编" for l in body)
    level = {"编": 2, "分编": 3, "章": 4, "节": 5} if not split else {"分编": 2, "章": 3, "节": 4}
    chunks: list[tuple[str, list[str]]] = [("", [])]
    preamble: list[str] = []
    seen_article = False
    for line in body:
        h = _heading(line)
        if h and split and h[0] in ("编", "附则"):
            chunks.append((h[1], []))
            continue
        if h:
            kind, text = h
            lv = level.get(kind, level["章"] if not split else 3)    # 不分编时，单独的"附则"按章处理
            if kind == "附则" and not split and any(_heading(l) and _heading(l)[0] == "编" for l in body):
                lv = level["编"]
            chunks[-1][1].append("#" * lv + " " + text)
            continue
        if ARTICLE_RE.match(line):
            seen_article = True
        elif not seen_article:
            preamble.append(line)
        chunks[-1][1].append(line)
    if not chunks[0][1] and len(chunks) > 1:
        chunks = chunks[1:]

    books = []
    for sub, lines_ in chunks:
        head = [f"# {title}"] + ([f"# {sub}"] if sub else []) + meta + ["<!-- INFO END -->"]
        books.append(parse_text("\n".join(head + lines_) + "\n", f"{path.name}#{sub or title}"))
    return Official(title, meta, books, preamble, appendix, tables, fixes)


def sha256(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def load(folder: Path) -> dict[str, tuple[dict, Official]]:
    """读 manifest.json，校验每个 docx 的 SHA-256，返回 {法律名: (清单条目, 文本)}。"""
    manifest = json.loads((folder / "manifest.json").read_text(encoding="utf-8"))
    out = {}
    for entry in manifest["laws"]:
        p = folder / entry["file"]
        got = sha256(p)
        if got != entry["sha256"]:
            raise ValueError(f"{p.name} 的 SHA-256 与 manifest.json 不符：{got}")
        out[entry["title"]] = (entry, read_docx(p, entry["title"]))
    return out
