-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.LawInterpretation.D_2c909fdd678bf17901678bf8cb940bbd

/-! # 全国人民代表大会常务委员会关于《中华人民共和国刑法》第三百八十四条第一款的解释

法律解释。全国人民代表大会常务委员会，2002-04-28 公布，2002-04-28 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `2c909fdd678bf17901678bf8cb940bbd` 的官方 docx，SHA-256 `f10c459d0f890c67a15e79a7baa43e6a875dee36f485e74ac4d083fab5034535`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["全国人民代表大会常务委员会讨论了刑法第三百八十四条第一款规定的国家工作人员利用职务上的便利，挪用公款“归个人使用”的含义问题，解释如下：",
   "有下列情形之一的，属于挪用公款“归个人使用”：",
   "（一）将公款供本人、亲友或者其他自然人使用的；",
   "（二）以个人名义将公款供其他单位使用的；",
   "（三）个人决定以单位名义将公款供其他单位使用，谋取个人利益的。",
   "现予公告。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于《中华人民共和国刑法》第三百八十四条第一款的解释", category := "法律解释",
    published := "2002-04-28", effective := "2002-04-28", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.LawInterpretation.D_2c909fdd678bf17901678bf8cb940bbd
