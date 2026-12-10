"""从国家法律法规数据库下载官方 docx。

用法：
    python3 -I tools/fetch_flk.py                       # 核对 sources/flk/ 里民法典、劳动合同法的文件
    python3 -I tools/fetch_flk.py --write               # 同上，有变化时覆盖并更新 manifest.json
    python3 -I tools/fetch_flk.py --corpus data/flk     # 按 sources/flk/corpus.json 下载全语料，并核对 SHA-256
    python3 -I tools/fetch_flk.py --refresh data/flk    # 重新列出数据库的现行文件，全部下载，重写 corpus.json
    python3 -I tools/fetch_flk.py --history data/flk-history          # 按 sources/flk/history.json 下载旧版本并核对
    python3 -I tools/fetch_flk.py --history-refresh data/flk-history  # 重新列出被引法律的旧版本，下载，重写 history.json

用的是数据库网页自己调用的同一组请求：
    /law-search/search/list                              按分类列出文件（编号、标题、日期、时效性）
    /law-search/search/flfgDetails?bbbs=<编号>          详情
    /law-search/download/pc?format=docx&bbbs=<编号>     取得 docx 的下载地址（一小时内有效）
请求之间有间隔，最多三个并发。

注意：民法典、劳动合同法只核对 manifest 里记录的那一版。法律修正后新版本是另一个编号，
需要在数据库里查到新编号再写进 manifest.json；--refresh 会自动拿到全语料的新版本。
"""
from __future__ import annotations

import csv
import hashlib
import json
import sys
import tempfile
import threading
import time
import urllib.error
import urllib.parse
import urllib.request
from concurrent.futures import ThreadPoolExecutor
from datetime import date
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(Path(__file__).resolve().parent))
from cnlaw.flk_corpus import GROUPS, STATUS, is_current  # noqa: E402
from cnlaw.repealed import repealed_titles  # noqa: E402

FLK = "https://flk.npc.gov.cn"
MANIFEST = ROOT / "sources" / "flk" / "manifest.json"
CORPUS = ROOT / "sources" / "flk" / "corpus.json"
HISTORY = ROOT / "sources" / "flk" / "history.json"
CROSS = ROOT / "results" / "cross_law_references.csv"
UA = {"User-Agent": "lean-law-cn/fetch_flk"}


def fetch(req, tries: int = 5) -> bytes:
    for k in range(tries):
        try:
            with urllib.request.urlopen(req, timeout=90) as r:
                return r.read()
        except (urllib.error.URLError, ConnectionError, TimeoutError):
            if k == tries - 1:
                raise
            time.sleep(5 * (k + 1))
    raise AssertionError


def api(path: str, **params) -> dict:
    data = json.loads(fetch(urllib.request.Request(f"{FLK}{path}?{urllib.parse.urlencode(params)}", headers=UA)))
    if data.get("code") != 200:
        raise RuntimeError(f"{path}: {data.get('msg')}")
    return data["data"]


def docx(bbbs: str) -> bytes:
    url = api("/law-search/download/pc", format="docx", bbbs=bbbs, fileId="")["url"]
    return fetch(urllib.request.Request(url, headers=UA))


def list_all() -> list[dict]:
    rows = []
    for group, codes in GROUPS.items():
        page = 1
        while True:
            body = {"searchContent": "", "searchType": 2, "searchRange": 1, "sxrq": [], "gbrq": [], "sxx": [],
                    "flfgCodeId": codes, "zdjgCodeId": [], "gbrqYear": [],
                    "orderByParam": {"order": "-1", "sort": ""}, "pageNum": page, "pageSize": 100}
            req = urllib.request.Request(f"{FLK}/law-search/search/list", data=json.dumps(body).encode(),
                                         headers={**UA, "Content-Type": "application/json;charset=UTF-8"})
            r = json.loads(fetch(req))
            for x in r.get("rows") or []:
                rows.append({**{k: x.get(k) for k in ("bbbs", "title", "gbrq", "sxrq", "sxx", "zdjgName", "flxz")},
                             "group": group})
            if page * 100 >= r.get("total", 0) or not r.get("rows"):
                break
            page += 1
            time.sleep(0.5)
        time.sleep(0.5)
    return rows


def download_many(bbbs_list: list[str], folder: Path, want: dict[str, str] | None = None) -> dict[str, str]:
    """下载到 folder/<编号>.docx；已存在且 SHA-256 符合 want 的跳过。返回 {编号: SHA-256}。"""
    folder.mkdir(parents=True, exist_ok=True)
    out, lock = {}, threading.Lock()

    def one(b: str) -> None:
        p = folder / f"{b}.docx"
        if p.exists() and want and hashlib.sha256(p.read_bytes()).hexdigest() == want.get(b):
            with lock:
                out[b] = want[b]
            return
        blob = docx(b)
        p.write_bytes(blob)
        with lock:
            out[b] = hashlib.sha256(blob).hexdigest()
        time.sleep(0.4)

    with ThreadPoolExecutor(3) as ex:
        for i, _ in enumerate(ex.map(one, bbbs_list), 1):
            if i % 100 == 0:
                print(f"  {i}/{len(bbbs_list)}", flush=True)
    return out


def check_modeled(write: bool) -> None:
    manifest = json.loads(MANIFEST.read_text(encoding="utf-8"))
    changed = False
    for e in manifest["laws"]:
        d = api("/law-search/search/flfgDetails", bbbs=e["bbbs"])
        blob = docx(e["bbbs"])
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


def corpus_manifest(rows: list[dict], digests: dict[str, str], retrieved: str) -> dict:
    docs = [{"bbbs": r["bbbs"], "title": r["title"], "group": r["group"], "category": r["flxz"] or "",
             "issuer": r["zdjgName"] or "", "published": r["gbrq"] or "", "effective": r["sxrq"] or "",
             "status": STATUS.get(str(r["sxx"]), "（数据库不标时效性）"), "sha256": digests[r["bbbs"]]}
            for r in rows if is_current(r)]
    return {"source": "国家法律法规数据库 flk.npc.gov.cn：宪法、法律、法律解释、有关法律问题和重大问题的决定、"
                      "修正案、行政法规、监察法规、司法解释中，标为有效或尚未生效的文件（决定类不标时效性，全收）",
            "retrieved": retrieved,
            "download": "python3 -I tools/fetch_flk.py --corpus <目录>",
            "documents": docs,
            "repealed": repealed_titles(rows)}


def history_manifest(rows: list[dict], digests: dict[str, str], retrieved: str) -> dict:
    """被其他文件引用的法律，数据库里标为"已修改"的旧版本。"""
    docs = [{"bbbs": r["bbbs"], "title": r["title"], "group": r["group"], "category": r["flxz"] or "",
             "issuer": r["zdjgName"] or "", "published": r["gbrq"] or "", "effective": r["sxrq"] or "",
             "status": STATUS.get(str(r["sxx"]), ""), "sha256": digests[r["bbbs"]]}
            for r in sorted(rows, key=lambda r: (r["title"], r["sxrq"] or r["gbrq"] or ""))]
    return {"source": "国家法律法规数据库 flk.npc.gov.cn：被现行文件引用的法律、法规（results/cross_law_references.csv）"
                      "标为已修改的旧版本，用来对照引用方公布时被引法律的条文",
            "retrieved": retrieved,
            "download": "python3 -I tools/fetch_flk.py --history <目录>",
            "documents": docs}


def cited_titles() -> set[str]:
    with open(CROSS, encoding="utf-8") as f:
        return {r["被引文件"] for r in csv.DictReader(f) if r["结果"] in ("ok", "missing")}


def main() -> None:
    args = sys.argv[1:]
    if "--corpus" in args:
        folder = Path(args[args.index("--corpus") + 1])
        data = json.loads(CORPUS.read_text(encoding="utf-8"))
        want = {d["bbbs"]: d["sha256"] for d in data["documents"]}
        got = download_many(list(want), folder, want)
        bad = [b for b in want if got.get(b) != want[b]]
        print(f"{len(want)} 份，{len(want) - len(bad)} 份与清单一致" + (f"，{len(bad)} 份不一致（数据库可能更新了，可用 --refresh）" if bad else ""))
    elif "--history" in args:
        folder = Path(args[args.index("--history") + 1])
        data = json.loads(HISTORY.read_text(encoding="utf-8"))
        want = {d["bbbs"]: d["sha256"] for d in data["documents"]}
        got = download_many(list(want), folder, want)
        bad = [b for b in want if got.get(b) != want[b]]
        print(f"{len(want)} 份旧版本，{len(want) - len(bad)} 份与清单一致" + (f"，{len(bad)} 份不一致" if bad else ""))
    elif "--history-refresh" in args:
        folder = Path(args[args.index("--history-refresh") + 1])
        cited = cited_titles()
        rows = [r for r in list_all() if r["title"] in cited and str(r["sxx"]) == "2"]
        digests = download_many([r["bbbs"] for r in rows], folder)
        HISTORY.write_text(json.dumps(history_manifest(rows, digests, date.today().isoformat()),
                                      ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
        print(f"被引法律的旧版本 {len(rows)} 份，清单已写入 {HISTORY.relative_to(ROOT)}")
    elif "--refresh" in args:
        folder = Path(args[args.index("--refresh") + 1])
        rows = list_all()
        cur = [r for r in rows if is_current(r)]
        digests = download_many([r["bbbs"] for r in cur], folder)
        CORPUS.write_text(json.dumps(corpus_manifest(rows, digests, date.today().isoformat()),
                                     ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
        print(f"现行文件 {len(cur)} 份，清单已写入 {CORPUS.relative_to(ROOT)}")
    else:
        check_modeled("--write" in args)


if __name__ == "__main__":
    main()
