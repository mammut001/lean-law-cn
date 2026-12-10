-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff80818188d7445c018902db87cd09c4

/-! # 全国人民代表大会常务委员会关于设立全国人民代表大会常务委员会代表工作委员会的决定

有关法律问题和重大问题的决定。全国人民代表大会常务委员会，2023-06-28 公布，2023-06-28 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff80818188d7445c018902db87cd09c4` 的官方 docx，SHA-256 `0a31ba58e3ec7b0a16f04985fb64cbf2eeacdb571efc3f13091498b9ce6b2c60`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第十四届全国人民代表大会常务委员会第三次会议审议了全国人民代表大会常务委员会委员长会议关于提请审议设立全国人民代表大会常务委员会代表工作委员会的议案，决定设立全国人民代表大会常务委员会代表工作委员会。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于设立全国人民代表大会常务委员会代表工作委员会的决定", category := "有关法律问题和重大问题的决定（部分）",
    published := "2023-06-28", effective := "2023-06-28", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff80818188d7445c018902db87cd09c4
