"""扫描：现行文件里还在引用已经整部废止的法律。

"整部废止"按国家法律法规数据库判断：某个标题的所有版本都标为"已废止"，没有有效、已修改或尚未生效的版本。
例如民法典第一千二百六十条废止的婚姻法、继承法、民法通则、收养法、担保法、合同法、物权法、侵权责任法、
民法总则，以及被后来的法律取代的环境保护法、外资企业法等。

废止日期也从现行文本里找：引用某部已废止法律、并且所在句子里有"废止"二字的，算作废止条款，
取该文件的施行日期为废止日期（"本法自×年×月×日起施行。《……》同时废止"）。找不到废止条款的，废止日期留空。

每一处命中都只是"机械发现"，需要人读：
  - 废止条款本身、过渡性规定（"民法典施行前……适用当时的合同法"）是合理的引用；
  - 文件在废止之后公布或修改过却仍引用旧法，嫌疑最大；
  - 废止之前公布、此后没修改过的文件，引用可能只是没来得及清理。
"""
from __future__ import annotations

import re
from collections import defaultdict
from dataclasses import dataclass

CN_NUM = "零一二三四五六七八九十百千"
TRANSITIONAL = re.compile(r"施行前|施行以前|生效前|实施前|原《|已废止|废止的|当时的|民法典施行")


def short_name(title: str) -> str:
    return title.replace("中华人民共和国", "").replace(" ", "").replace("　", "")


def repealed_titles(catalog: list[dict]) -> list[dict]:
    """整部废止的文件：同一标题的所有版本都是"已废止"（sxx=1）。返回 [{title, group, published}]。"""
    by = defaultdict(list)
    for r in catalog:
        by[short_name(r["title"])].append(r)
    out = []
    for v in by.values():
        if all(str(x["sxx"]) == "1" for x in v):
            last = max(v, key=lambda x: x["gbrq"] or "")
            out.append({"title": last["title"], "group": last["group"], "published": last["gbrq"] or ""})
    return sorted(out, key=lambda r: (r["group"], r["title"]))


def citation_re(names) -> re.Pattern:
    """《中华人民共和国××法》《××法》，以及不带书名号、紧跟条号的"××法第五十二条"。
    前面紧挨着汉字的不算（"劳动合同法"不是"合同法"）。"""
    alt = "|".join(re.escape(n) for n in sorted(names, key=len, reverse=True))
    return re.compile(rf"《(?:中华人民共和国)?({alt})》|(?<![一-鿿])(?:中华人民共和国)?({alt})(?=第[{CN_NUM}]+条)")


def _sentence(text: str, s: int, e: int) -> str:
    a = max(text.rfind("。", 0, s), text.rfind("；", 0, s)) + 1
    b = min([x for x in (text.find("。", e), text.find("；", e)) if x >= 0] or [len(text)])
    return text[a:b + 1]


@dataclass
class Hit:
    law: str              # 被引用的已废止法律（简称）
    doc: str              # 引用它的文件
    level: str
    publish: str          # 文件公布日期
    effective: str        # 文件施行日期
    where: str            # 第几条 / 序言 / 附件
    context: str
    repeal_clause: bool   # 所在句子是在废止它
    transitional: bool    # 上下文像过渡性规定
    repealed_on: str = ""         # 废止日期（找到废止条款时）
    repealed_by: str = ""         # 废止它的文件
    after_repeal: bool | None = None   # 文件公布日期不早于废止日期


def scan(doc: str, level: str, publish: str, effective: str, segments, pattern: re.Pattern) -> list[Hit]:
    """segments: [(位置, 文字)]。"""
    hits = []
    for where, t in segments:
        for m in pattern.finditer(t):
            law = m.group(1) or m.group(2)
            ctx = t[max(0, m.start() - 40): m.end() + 40]
            sent = _sentence(t, m.start(), m.end())
            hits.append(Hit(law, doc, level, publish, effective, where, ctx,
                            "废止" in sent and not TRANSITIONAL.search(sent.replace("同时废止", "")),
                            bool(TRANSITIONAL.search(ctx))))
    return hits


def date_repeals(hits: list[Hit]) -> dict[str, tuple[str, str]]:
    """{简称: (废止日期, 废止它的文件)}，取最早的废止条款；并回填每条命中的 after_repeal。"""
    when: dict[str, tuple[str, str]] = {}
    for h in hits:
        if h.repeal_clause and h.effective and (h.law not in when or h.effective < when[h.law][0]):
            when[h.law] = (h.effective, h.doc)
    for h in hits:
        if h.law in when:
            h.repealed_on, h.repealed_by = when[h.law]
            h.after_repeal = h.publish >= h.repealed_on
    return when
