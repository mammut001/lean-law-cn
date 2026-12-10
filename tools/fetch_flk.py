"""按 sources/flk/manifest.json 重新从国家法律法规数据库下载官方 docx，核对是否有变化。

用法：
    python3 -I tools/fetch_flk.py            # 只核对：下载到临时目录，和仓库里的文件比 SHA-256
    python3 -I tools/fetch_flk.py --write    # 有变化时覆盖仓库里的文件并更新 manifest.json

用的是数据库详情页"下载"按钮所调用的同一组请求：
    /law-search/search/flfgDetails?bbbs=<编号>        详情（公布日期、施行日期、文件路径）
    /law-search/download/pc?format=docx&bbbs=<编号>   取得 docx 的下载地址

注意：这里只核对 manifest 里记录的那一版。法律修正后，新版本在数据库里是另一个编号，
需要在数据库里查到新编号再写进 manifest.json。
"""
from __future__ import annotations

import hashlib
import json
import sys
import tempfile
import urllib.parse
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
FLK = "https://flk.npc.gov.cn"
MANIFEST = ROOT / "sources" / "flk" / "manifest.json"


def get(url: str) -> bytes:
    req = urllib.request.Request(url, headers={"User-Agent": "lean-law-cn/fetch_flk"})
    with urllib.request.urlopen(req, timeout=60) as r:
        return r.read()


def api(path: str, **params) -> dict:
    data = json.loads(get(f"{FLK}{path}?{urllib.parse.urlencode(params)}"))
    if data.get("code") != 200:
        raise RuntimeError(f"{path}: {data.get('msg')}")
    return data["data"]


def main() -> None:
    write = "--write" in sys.argv[1:]
    manifest = json.loads(MANIFEST.read_text(encoding="utf-8"))
    changed = False
    for e in manifest["laws"]:
        d = api("/law-search/search/flfgDetails", bbbs=e["bbbs"])
        url = api("/law-search/download/pc", format="docx", bbbs=e["bbbs"], fileId="")["url"]
        blob = get(url)
        digest = hashlib.sha256(blob).hexdigest()
        same = digest == e["sha256"]
        print(f"{e['title']}：公布 {d['gbrq']}，施行 {d['sxrq']}，docx {'未变' if same else '有变化 ' + digest}")
        if not same and write:
            (MANIFEST.parent / e["file"]).write_bytes(blob)
            e.update(sha256=digest, published=d["gbrq"], effective=d["sxrq"],
                     oss_word_path=d["ossFile"]["ossWordPath"])
            changed = True
        elif not same:
            tmp = Path(tempfile.gettempdir()) / e["file"]
            tmp.write_bytes(blob)
            print(f"  新文件在 {tmp}；确认后用 --write 覆盖")
    if changed:
        MANIFEST.write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
