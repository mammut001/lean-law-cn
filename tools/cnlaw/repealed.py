"""扫描：现行文件里还在引用民法典第一千二百六十条废止的九部法律。

民法典第一千二百六十条：本法自2021年1月1日起施行。《中华人民共和国婚姻法》、
《中华人民共和国继承法》、《中华人民共和国民法通则》、《中华人民共和国收养法》、
《中华人民共和国担保法》、《中华人民共和国合同法》、《中华人民共和国物权法》、
《中华人民共和国侵权责任法》、《中华人民共和国民法总则》同时废止。

每一处命中都只是"机械发现"，需要人读：
  - 过渡性规定（"民法典施行前……适用当时的合同法"）是合理的引用；
  - 文件在 2021 年以后修改过却仍引用旧法，嫌疑最大；
  - 2021 年以前制定、此后没修改过的文件，引用可能只是没来得及清理。
"""
from __future__ import annotations

import re
from dataclasses import dataclass

REPEALED = ["婚姻法", "继承法", "民法通则", "收养法", "担保法", "合同法", "物权法", "侵权责任法", "民法总则"]
CIVIL_CODE_EFFECTIVE = "2021-01-01"

# 《中华人民共和国合同法》《合同法》，以及不带书名号、紧跟条号的"合同法第五十二条"
# 注意排除"劳动合同法""农村土地承包合同法"之类包含这些字的其他法律
NAME = "|".join(REPEALED)
RE_CITE = re.compile(
    rf"《(?:中华人民共和国)?({NAME})》"
    rf"|(?<![一-鿿])(?:中华人民共和国)?({NAME})(?=第[零一二三四五六七八九十百千]+条)"
)
TRANSITIONAL = re.compile(r"施行前|施行以前|生效前|实施前|原《|已废止|废止的|当时的|民法典施行")


@dataclass
class Hit:
    law: str            # 被引用的已废止法律
    doc: str            # 引用它的文件
    level: str
    publish: str        # 文件（最新版本）的公布日期
    article: str        # 出现在第几条
    context: str
    transitional: bool  # 上下文看起来像过渡性规定
    after_2021: bool    # 文件在民法典施行后公布或修改过


def scan_text(doc: str, level: str, publish: str, articles) -> list[Hit]:
    hits = []
    for a in articles:
        texts = [p.text for p in a.paras] + [it for p in a.paras for it in p.items]
        for t in texts:
            for m in RE_CITE.finditer(t):
                law = m.group(1) or m.group(2)
                ctx = t[max(0, m.start() - 40): m.end() + 40]
                hits.append(Hit(law, doc, level, publish,
                                f"第{a.label}条", ctx,
                                bool(TRANSITIONAL.search(ctx)),
                                publish >= CIVIL_CODE_EFFECTIVE))
    return hits
