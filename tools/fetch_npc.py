"""从中国人大网（www.npc.gov.cn）下载国家法律法规数据库里没有的旧版本法律文本。

用法：
    python3 -I tools/fetch_npc.py <目录>            # 按 sources/npc/history.json 下载，并核对 SHA-256
    python3 -I tools/fetch_npc.py <目录> --write    # 同上，把下载到的 SHA-256 写进 history.json

数据库的版本记录大多从 2017 年前后才开始，更早的文本只能另找。中国人大网旧站
（/zgrdw/ 下面）保存着全国人大常委会公报（wxzl/gongbao）、法律文献（wxzl/wxzl）
和当年随新闻发布的法律全文；history.json 记的就是这些网页的地址。

一部法律的全文有时分成几页（content_N.htm、content_N_2.htm……），都下载，依次存成
<编号>.p1.html、<编号>.p2.html……；SHA-256 按页序把各页的字节接起来算。
"""
from __future__ import annotations

import hashlib
import json
import re
import sys
import time
import urllib.error
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
HISTORY = ROOT / "sources" / "npc" / "history.json"
UA = {"User-Agent": "Mozilla/5.0 (lean-law-cn/fetch_npc)"}


def fetch(url: str, tries: int = 4) -> bytes:
    for k in range(tries):
        try:
            req = urllib.request.Request(url, headers=UA)
            with urllib.request.urlopen(req, timeout=60) as r:
                if r.geturl().rstrip("/").endswith(("npc.gov.cn", "/npc/index.html")):
                    raise ValueError(f"{url} 被转到了首页：网页已经不在")
                return r.read()
        except (urllib.error.URLError, ConnectionError, TimeoutError):
            if k == tries - 1:
                raise
            time.sleep(3 * (k + 1))
    raise AssertionError


def pages(url: str) -> list[bytes]:
    first = fetch(url)
    out = [first]
    m = re.search(r"/content_(\d+)\.htm$", url)
    if m:
        n = m.group(1)
        more = sorted({int(x) for x in re.findall(rf"content_{n}_(\d+)\.htm".encode(), first)})
        base = url.rsplit("/", 1)[0]
        for i in more:
            time.sleep(1)
            out.append(fetch(f"{base}/content_{n}_{i}.htm"))
    return out


def main() -> None:
    folder = Path(sys.argv[1])
    write = "--write" in sys.argv
    folder.mkdir(parents=True, exist_ok=True)
    data = json.loads(HISTORY.read_text(encoding="utf-8"))
    bad = 0
    for d in data["documents"]:
        ps = pages(d["url"])
        for old in folder.glob(f"{d['id']}.p*.html"):
            old.unlink()
        for i, b in enumerate(ps, 1):
            (folder / f"{d['id']}.p{i}.html").write_bytes(b)
        got = hashlib.sha256(b"".join(ps)).hexdigest()
        if write:
            d["pages"], d["sha256"] = len(ps), got
        elif got != d.get("sha256") or len(ps) != d.get("pages"):
            print(f"不一致：{d['id']} {d['title']}（{len(ps)} 页，{got}）")
            bad += 1
        print(d["id"], d["title"], d["published"], len(ps), "页")
        time.sleep(1)
    if write:
        HISTORY.write_text(json.dumps(data, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
    if bad:
        sys.exit(1)


if __name__ == "__main__":
    main()
