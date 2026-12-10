-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc6061730b53

/-! # 最高人民法院关于违法的建筑物、构筑物、设施等强制拆除问题的批复

司法解释。最高人民法院，2013-03-27 公布，2013-04-03 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffbbe41015ffc6061730b53` 的官方 docx，SHA-256 `2b46123bfae370771b377a7cc713c5a1daa1ae550bf83c19cd8364f453617aa7`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔2013〕5号",
   "（2013年3月25日最高人民法院审判委员会第1572次会议通过　2013年3月27日最高人民法院公告公布　自2013年4月3日起施行）",
   "北京市高级人民法院：",
   "根据行政强制法和城乡规划法有关规定精神，对涉及违反城乡规划法的违法建筑物、构筑物、设施等的强制拆除，法律已经授予行政机关强制执行权，人民法院不受理行政机关提出的非诉行政执行申请。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于违法的建筑物、构筑物、设施等强制拆除问题的批复", category := "司法解释",
    published := "2013-03-27", effective := "2013-04-03", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc6061730b53
