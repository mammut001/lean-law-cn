-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.LawInterpretation.D_2c909fdd678bf17901678bf8d4350c53

/-! # 全国人民代表大会常务委员会关于《中华人民共和国刑法》第三百四十一条、第三百一十二条的解释

法律解释。全国人民代表大会常务委员会，2014-04-24 公布，2014-04-24 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `2c909fdd678bf17901678bf8d4350c53` 的官方 docx，SHA-256 `7bc2317b25062a17167bb7fc8138f4e67a5d51821db6ef834ff9e16512546d59`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["全国人民代表大会常务委员会根据司法实践中遇到的情况，讨论了刑法第三百四十一条第一款规定的非法收购国家重点保护的珍贵、濒危野生动物及其制品的含义和收购刑法第三百四十一条第二款规定的非法狩猎的野生动物如何适用刑法有关规定的问题，解释如下：",
   "知道或者应当知道是国家重点保护的珍贵、濒危野生动物及其制品，为食用或者其他目的而非法购买的，属于刑法第三百四十一条第一款规定的非法收购国家重点保护的珍贵、濒危野生动物及其制品的行为。",
   "知道或者应当知道是刑法第三百四十一条第二款规定的非法狩猎的野生动物而购买的，属于刑法第三百一十二条第一款规定的明知是犯罪所得而收购的行为。",
   "现予公告。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于《中华人民共和国刑法》第三百四十一条、第三百一十二条的解释", category := "法律解释",
    published := "2014-04-24", effective := "2014-04-24", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.LawInterpretation.D_2c909fdd678bf17901678bf8d4350c53
