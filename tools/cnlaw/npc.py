"""中国人大网（npc.gov.cn）上的旧版本法律文本：网页 -> 行 -> Official。

清单是 sources/npc/history.json，网页由 tools/fetch_npc.py 下载。网页里的文字只做这几样整理：
- 去掉网页本身的东西（导航、“上一页 1 2 3 下一页”、“打印本页”、来源、责任编辑……）；
- 全角数字换成半角（新华社稿用全角数字，数据库的文本用半角）；
- 标题行后面的“（修订）”“（修正）”“（2014年）”去掉，按清单里的标题对齐；
- 题注用半角括号的，换成全角括号（只为认出题注）。
其余一字不改：网页上原有的错字、漏字（如劳动合同法公报文本第六十五条“第三十八规定”）照样保留。
"""
from __future__ import annotations

import hashlib
import html
import json
import re
from pathlib import Path

from .flk_corpus import Entry
from .official import Official, read_lines
from .parse import ARTICLE_RE

FULLWIDTH = str.maketrans("０１２３４５６７８９", "0123456789")
NAV = re.compile(r"^(?:上一页|下一页|[\d\s]+|(?:上一页)?[\s\d]*(?:下一页)?)$")
STOP = ("责任编辑", "编       辑", "编辑：", "<< 返回", "【打印", "相关文章", "相关文件", "【关闭")
CONTENT = [re.compile(p) for p in (r'id="Zoom"[^>]*>', r'class="(?:TRS_Editor|TRS_UEDITOR)[^"]*"[^>]*>')]


def page_lines(b: bytes) -> list[str]:
    t = b.decode("utf-8", errors="replace")
    for rx in CONTENT:
        m = rx.search(t)
        if m:
            t = t[m.end():]
            break
    t = re.sub(r"<!--.*?-->|<script.*?</script>|<style.*?</style>|<title>.*?</title>", "", t, flags=re.S | re.I)
    t = re.sub(r"<(?:br|/?p|/?div|/?h\d|/?li|/?tr|/?table)\b[^>]*>", "\n", t, flags=re.I)
    t = html.unescape(re.sub(r"<[^>]+>", "", t))
    out = []
    for line in t.split("\n"):
        line = line.replace("\xa0", " ").strip()
        if not line or NAV.match(line):
            continue
        if line.startswith(STOP):
            break
        out.append(line.translate(FULLWIDTH))
    return out


def html_lines(pages: list[bytes], title: str) -> list[str]:
    lines: list[str] = []
    for b in pages:
        lines += page_lines(b)
    key = lambda s: re.sub(r"[\s　]", "", s)
    want = key(title)
    first = next((k for k, x in enumerate(lines) if ARTICLE_RE.match(x)), len(lines))
    # 正文前最后一次出现标题（可能带“（修订）”）的那一行：标题之前是网页导航、主席令
    at = [k for k in range(first) if re.fullmatch(re.escape(want) + r"(?:[（(][^）)]{1,8}[）)])?", key(lines[k]))]
    junk = lambda x: x.startswith(("当前位置", "中国人大网 www", "浏览字号", "来源：")) or "打印本页" in x
    if at:
        lines = [title] + [x for x in lines[at[-1] + 1:first] if not junk(x)] + lines[first:]
    else:
        lines = [title] + [x for x in lines[:first] if not junk(x)] + lines[first:]
    if len(lines) > 1 and lines[1].startswith("(") and "通过" in lines[1]:
        lines[1] = "（" + lines[1][1:].rstrip(")") + ("）" if lines[1].endswith(")") else "")   # 题注用半角括号的
    # 最后一条之后的网页文字（“全国人大”“来源：”）：不像条文的续段（句末有标点）就去掉
    last = max(k for k, x in enumerate(lines) if ARTICLE_RE.match(x))
    keep = last + 1
    while keep < len(lines) and re.search(r"[。；：]$", lines[keep]):
        keep += 1
    return lines[:keep]


def load_npc(manifest: Path, folder: Path) -> list[tuple[Entry, Official]]:
    data = json.loads(manifest.read_text(encoding="utf-8"))
    out = []
    for d in data["documents"]:
        ps = [(folder / f"{d['id']}.p{i}.html").read_bytes() for i in range(1, d["pages"] + 1)]
        got = hashlib.sha256(b"".join(ps)).hexdigest()
        if got != d["sha256"]:
            raise ValueError(f"{d['title']}（{d['id']}）的 SHA-256 与清单不符：{got}")
        e = Entry(d["id"], d["title"], d["group"], d["category"], d["issuer"], d["published"], d["effective"],
                  d["status"], d["sha256"], source=f"中国人大网{d['section']} {d['url']}"
                  + (f"（{d['pages']} 页）" if d["pages"] > 1 else ""))
        out.append((e, read_lines(html_lines(ps, d["title"]), [], d["id"], d["title"], split_books=False)))
    return out
