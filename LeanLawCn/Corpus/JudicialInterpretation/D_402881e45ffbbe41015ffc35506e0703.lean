-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc35506e0703

/-! # 最高人民法院关于海关行政处罚案件诉讼管辖问题的解释

司法解释。最高人民法院，2002-01-30 公布，2002-02-07 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffbbe41015ffc35506e0703` 的官方 docx，SHA-256 `3db46ee64421605ccd0b8a16b06474070f729719e9a495f389ab91f3a2f103a1`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔2002〕4号",
   "（2002年1月28日最高人民法院审判委员会第1209次会议通过　2002年1月30日最高人民法院公告公布　自2002年2月7日起施行）",
   "为规范海事法院的受理案件范围，根据《中华人民共和国行政诉讼法》的有关规定，现就海关行政处罚案件的诉讼管辖问题解释如下：",
   "相对人不服海关作出的行政处罚决定提起诉讼的案件，由有管辖权的地方人民法院依照《中华人民共和国行政诉讼法》的有关规定审理。相对人向海事法院提起诉讼的，海事法院不予受理。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于海关行政处罚案件诉讼管辖问题的解释", category := "司法解释",
    published := "2002-01-30", effective := "2002-02-07", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc35506e0703
