-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.LawInterpretation.D_2c909fdd678bf17901678bf8d1c90c17

/-! # 全国人民代表大会常务委员会关于《中华人民共和国刑法》第二百二十八条、第三百四十二条、第四百一十条的解释

法律解释。全国人民代表大会常务委员会，2009-08-27 公布，2009-08-27 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `2c909fdd678bf17901678bf8d1c90c17` 的官方 docx，SHA-256 `b6b3abbfd3a721ea4ef66a5c44525955ca8c9bc4fe6cea8e0ec1a09f420c7165`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["全国人民代表大会常务委员会讨论了刑法第二百二十八条、第三百四十二条、第四百一十条规定的“违反土地管理法规”和第四百一十条规定的“非法批准征收、征用、占用土地”的含义问题，解释如下：",
   "刑法第二百二十八条、第三百四十二条、第四百一十条规定的“违反土地管理法规”，是指违反土地管理法、森林法、草原法等法律以及有关行政法规中关于土地管理的规定。",
   "刑法第四百一十条规定的“非法批准征收、征用、占用土地”，是指非法批准征收、征用、占用耕地、林地等农用地以及其他土地。",
   "现予公告。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于《中华人民共和国刑法》第二百二十八条、第三百四十二条、第四百一十条的解释", category := "法律解释",
    published := "2009-08-27", effective := "2009-08-27", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.LawInterpretation.D_2c909fdd678bf17901678bf8d1c90c17
