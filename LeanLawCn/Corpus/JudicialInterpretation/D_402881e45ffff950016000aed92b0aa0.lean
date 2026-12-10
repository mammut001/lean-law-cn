-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff950016000aed92b0aa0

/-! # 最高人民法院关于对执行程序中的裁定的抗诉不予受理的批复

司法解释。最高人民法院，1995-08-10 公布，1995-08-10 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffff950016000aed92b0aa0` 的官方 docx，SHA-256 `78dc53709aa0862679810f4510765704332157d4602fea217d7bad167381f655`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["1995年8月10日      法复〔1995〕5号",
   "广东省高级人民法院：",
   "你院粤高法〔1995〕37号《关于人民法院在执行程序中作出的裁定检察院是否有权抗诉的请示》收悉。经研究，答复如下：",
   "根据《中华人民共和国民事诉讼法》的有关规定，人民法院为了保证已发生法律效力的判决、裁定或者其他法律文书的执行而在执行程序中作出的裁定，不属于抗诉的范围。因此，人民检察院针对人民法院在执行程序中作出的查封财产裁定提出抗诉，于法无据，人民法院不予受理。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于对执行程序中的裁定的抗诉不予受理的批复", category := "司法解释",
    published := "1995-08-10", effective := "1995-08-10", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff950016000aed92b0aa0
