"""读入国家法律法规数据库（flk.npc.gov.cn）的官方文本。

数据库详情页"下载"给出的 Word 文件（docx）放在 sources/flk/，来源、日期和 SHA-256 记在
sources/flk/manifest.json。这里把 docx 的段落转成和 LawRefBook 相同的 Markdown 结构，
再交给 parse.parse_text，所以后面的条、款、项切分和引用抽取与语料完全一样。

docx 的版式：标题、题注（"（……通过……修正）"）、目录、正文。目录里的标题在正文里会再出现一次，
正文从目录第一项第二次出现的地方开始。民法典的正文按"第X编"和"附则"分成八份。
"""
from __future__ import annotations

import hashlib
import json
import re
import zipfile
import xml.etree.ElementTree as ET
from dataclasses import dataclass
from pathlib import Path

from .parse import parse_text, normalize_heading, ARTICLE_RE, HEAD_KIND_RE, Book

W = "{http://schemas.openxmlformats.org/wordprocessingml/2006/main}"
LEVEL = {"分编": 2, "章": 3, "节": 4}


def docx_paragraphs(path: Path) -> list[str]:
    """docx 的全部段落文字（按出现顺序）。段落内的换行不应出现，出现就报错。"""
    with zipfile.ZipFile(path) as z:
        root = ET.fromstring(z.read("word/document.xml"))
    out = []
    for p in root.iter(W + "p"):
        buf = []
        for el in p.iter():
            if el.tag == W + "t":
                buf.append(el.text or "")
            elif el.tag == W + "tab":
                buf.append("\t")
            elif el.tag in (W + "br", W + "cr"):
                raise ValueError(f"{path.name}：段落内有换行，需要人工确认版式")
        out.append("".join(buf))
    return out


def _key(line: str) -> str:
    return normalize_heading(line).replace(" ", "")


def _heading(line: str) -> tuple[str, str] | None:
    """正文里的标题行 -> (种类, 规范化后的标题)；种类是 编/分编/章/节/附则。"""
    if ARTICLE_RE.match(line) or len(line) > 40 or line.endswith(("。", "；", "：")):
        return None
    text = normalize_heading(line)
    if text.replace(" ", "") == "附则":
        return "附则", "附则"
    m = HEAD_KIND_RE.match(text)
    return (m.group(2), text) if m else None


@dataclass
class Official:
    title: str
    meta: list[str]
    books: list[Book]        # 不分编的法律只有一份


def read_docx(path: Path) -> Official:
    lines = [p.strip() for p in docx_paragraphs(path)]
    lines = [l for l in lines if l]
    title = lines[0]
    i = 1
    meta = []
    while i < len(lines) and lines[i].startswith("（"):
        meta.append(lines[i])
        i += 1
    if i < len(lines) and _key(lines[i]) == "目录":
        first = _key(lines[i + 1])
        j = i + 2
        while _key(lines[j]) != first:
            j += 1
        i = j

    split_books = any(_heading(l) and _heading(l)[0] == "编" for l in lines[i:])
    chunks: list[tuple[str, list[str]]] = [("", [])]
    for line in lines[i:]:
        h = _heading(line)
        if h and split_books and h[0] in ("编", "附则"):
            chunks.append((h[1], []))
            continue
        if h:
            kind, text = h
            level = LEVEL.get(kind, 3)       # 不分编的法律里，"附则"按章处理
            chunks[-1][1].append("#" * level + " " + text)
        else:
            chunks[-1][1].append(line)
    if not chunks[0][1]:
        chunks = chunks[1:]

    books = []
    for sub, body in chunks:
        head = [f"# {title}"] + ([f"# {sub}"] if sub else []) + meta + ["<!-- INFO END -->"]
        books.append(parse_text("\n".join(head + body) + "\n", f"{path.name}#{sub or title}"))
    return Official(title, meta, books)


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
        out[entry["title"]] = (entry, read_docx(p))
    return out
