-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff9500160003a9507025d

/-! # 最高人民法院关于适用刑法第六十四条有关问题的批复

司法解释。最高人民法院，2013-10-21 公布，2013-10-21 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffff9500160003a9507025d` 的官方 docx，SHA-256 `82f0256e14f6dac552113987a5c85519781ec5862135d127d01888c9edef3615`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["2013年10月21日      法〔2013〕229号",
   "河南省高级人民法院：",
   "你院《关于刑法第六十四条法律适用问题的请示》收悉。经研究，批复如下：",
   "根据刑法第六十四条和《最高人民法院关于适用〈中华人民共和国刑事诉讼法〉的解释》第一百三十八条、第一百三十九条的规定，被告人非法占有、处置被害人财产的，应当依法予以追缴或者责令退赔。据此，追缴或者责令退赔的具体内容，应当在判决主文中写明；其中，判决前已经发还被害人的财产，应当注明。被害人提起附带民事诉讼，或者另行提起民事诉讼请求返还被非法占有、处置的财产的，人民法院不予受理。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于适用刑法第六十四条有关问题的批复", category := "司法解释",
    published := "2013-10-21", effective := "2013-10-21", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff9500160003a9507025d
