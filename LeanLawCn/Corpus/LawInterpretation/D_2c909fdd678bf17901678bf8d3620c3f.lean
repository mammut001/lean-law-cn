-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.LawInterpretation.D_2c909fdd678bf17901678bf8d3620c3f

/-! # 全国人民代表大会常务委员会关于《中华人民共和国刑法》第一百五十八条、第一百五十九条的解释

法律解释。全国人民代表大会常务委员会，2014-04-24 公布，2014-04-24 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `2c909fdd678bf17901678bf8d3620c3f` 的官方 docx，SHA-256 `d2f069730b448cc05f3ece5c9a0064b8a78f11afb537fe440b84969b775e6c09`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["全国人民代表大会常务委员会讨论了公司法修改后刑法第一百五十八条、第一百五十九条对实行注册资本实缴登记制、认缴登记制的公司的适用范围问题，解释如下：",
   "刑法第一百五十八条、第一百五十九条的规定，只适用于依法实行注册资本实缴登记制的公司。",
   "现予公告。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于《中华人民共和国刑法》第一百五十八条、第一百五十九条的解释", category := "法律解释",
    published := "2014-04-24", effective := "2014-04-24", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.LawInterpretation.D_2c909fdd678bf17901678bf8d3620c3f
