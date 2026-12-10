-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc0a135f042a

/-! # 最高人民法院关于《行政诉讼法》施行前法律未规定由法院受理的案件应如何处理的批复

司法解释。最高人民法院，1993-02-15 公布，1993-02-15 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffbbe41015ffc0a135f042a` 的官方 docx，SHA-256 `430370e48bbcd27b9f23fc30dfe159e7eb23c2e196d039410db83321ee8dc2e8`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["1993年2月15日      〔1992〕民他字第10号",
   "河南省高级人民法院：",
   "你院豫法（告）请〔1991〕38号《关于不服工商行政机关的查封、划拨通知书能否按民事或行政侵权案件受理的请示》收悉。",
   "经我院审判委员会讨论，同意你院请示报告中的第二种意见，即：开封市工商局1988年对开封市曹门经销部作出冻结划拨酒款通知书，并以“白条”为收据提走其1653件川曲酒替开封市豫川副食品联营公司冲抵货款的行为，是行政侵权行为，但案发在行政诉讼法施行之前，当时的法律没有规定法院受理此类案件，因此，人民法院不能受理。曹门经销部应向有关行政机关申请解决。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于《行政诉讼法》施行前法律未规定由法院受理的案件应如何处理的批复", category := "司法解释",
    published := "1993-02-15", effective := "1993-02-15", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc0a135f042a
