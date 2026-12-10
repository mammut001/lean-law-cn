-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_ff808181927f1276019448a29dca7d34

/-! # 最高人民法院关于《中华人民共和国公司法》第八十八条第一款不溯及适用的批复

司法解释。最高人民法院，2024-12-24 公布，2024-12-24 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808181927f1276019448a29dca7d34` 的官方 docx，SHA-256 `2160910d888fd21a305e8b6dcabc356829e3201d65a32a05820544e0f8a010f8`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔2024〕15号",
   "（2024年12月24日最高人民法院审判委员会第1939次会议通过，自2024年12月24日起施行）",
   "河南省高级人民法院：",
   "你院《关于公司法第八十八条第一款是否溯及适用的请示》收悉。经研究，批复如下：",
   "2024年7月1日起施行的《中华人民共和国公司法》第八十八条第一款仅适用于2024年7月1日之后发生的未届出资期限的股权转让行为。对于2024年7月1日之前股东未届出资期限转让股权引发的出资责任纠纷，人民法院应当根据原公司法等有关法律的规定精神公平公正处理。",
   "本批复公布施行后，最高人民法院以前发布的司法解释与本批复规定不一致的，不再适用。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于《中华人民共和国公司法》第八十八条第一款不溯及适用的批复", category := "司法解释",
    published := "2024-12-24", effective := "2024-12-24", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_ff808181927f1276019448a29dca7d34
