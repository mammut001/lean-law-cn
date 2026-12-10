-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff80808176f4df370177193f6b7e35bc

/-! # 第十三届全国人民代表大会第一次会议关于设立第十三届全国人民代表大会专门委员会的决定（失效）

有关法律问题和重大问题的决定。全国人民代表大会，2018-03-13 公布，2018-03-13 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff80808176f4df370177193f6b7e35bc` 的官方 docx，SHA-256 `78e69e7a30c62a49c614817fab8ac5b25a1b7121ca3f2c8479931ad26a8784f4`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["设立第十三届全国人民代表大会专门",
   "委员会的决定",
   "（2018年3月13日第十三届全国人民代表大会第一次会议通过）",
   "根据《中华人民共和国宪法》和有关法律的规定，第十三届全国人民代表大会第一次会议决定：第十三届全国人民代表大会设立民族委员会、宪法和法律委员会、监察和司法委员会、财政经济委员会、教育科学文化卫生委员会、外事委员会、华侨委员会、环境与资源保护委员会、农业与农村委员会、社会建设委员会。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "第十三届全国人民代表大会第一次会议关于设立第十三届全国人民代表大会专门委员会的决定（失效）", category := "有关法律问题和重大问题的决定（部分）",
    published := "2018-03-13", effective := "2018-03-13", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff80808176f4df370177193f6b7e35bc
