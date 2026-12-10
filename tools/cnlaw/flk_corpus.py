"""全语料：国家法律法规数据库里全部现行的国家层面文件。

清单在 sources/flk/corpus.json（每份文件的编号、标题、类别、公布和施行日期、时效性、docx 的 SHA-256）；
docx 本身体积较大，不放进仓库，用 tools/fetch_flk.py --corpus <目录> 下载，文件名是"<编号>.docx"。

"现行"指数据库标为"有效"或"尚未生效"的文件，以及没有时效性标注的有关法律问题和重大问题的决定
（它们在数据库里本来就不标时效性）。同一标题同时有"有效"和"尚未生效"两个版本时，两个都收。
"""
from __future__ import annotations

import json
import re
from dataclasses import dataclass
from pathlib import Path

from .official import read_docx, sha256, Official

STATUS = {"1": "已废止", "2": "已修改", "3": "有效", "4": "尚未生效"}
GROUPS = {  # 数据库分类 -> 法律法规分类代码（search/list 的 flfgCodeId）
    "宪法": [100], "法律": [102, 110, 120, 130, 140, 150, 155, 160, 170], "法律解释": [180],
    "有关法律问题和重大问题的决定": [190], "修正案": [195], "行政法规": [210], "监察法规": [220],
    "司法解释": [320, 330, 340],
}
# 这些文件的"第X条"是在改写别的文件（修正案、修改决定），不参加本文件内部的引用和条号检查
QUOTING = re.compile(r"修正案|关于修改|修改〈|修改《.*》的决定|废止.*的决定")


def is_current(row: dict) -> bool:
    s = str(row.get("sxx"))
    return s in ("3", "4") or (row["group"] == "有关法律问题和重大问题的决定" and s == "None")


@dataclass
class Entry:
    bbbs: str
    title: str
    group: str
    category: str
    issuer: str
    published: str
    effective: str
    status: str
    sha256: str
    source: str = ""        # 不是数据库的文件时，文本从哪里来（中国人大网的网页）

    @property
    def checkable(self) -> bool:
        return not QUOTING.search(self.title)


def load_manifest(path: Path) -> list[Entry]:
    data = json.loads(path.read_text(encoding="utf-8"))
    return [Entry(**d) for d in data["documents"]]


def load_docs(manifest: Path, folder: Path) -> list[tuple[Entry, Official]]:
    out = []
    for e in load_manifest(manifest):
        p = folder / f"{e.bbbs}.docx"
        got = sha256(p)
        if got != e.sha256:
            raise ValueError(f"{e.title}（{p.name}）的 SHA-256 与清单不符：{got}")
        out.append((e, read_docx(p, e.title, split_books=False)))
    return out
