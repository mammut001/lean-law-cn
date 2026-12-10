-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff950016000824ae30840

/-! # 最高人民法院关于当事人对驳回其申请撤销仲裁裁决的裁定不服而申请再审，人民法院不予受理问题的批复

司法解释。最高人民法院，2004-07-26 公布，2004-07-29 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffff950016000824ae30840` 的官方 docx，SHA-256 `8b71cef0cfb1a06bc6392bf7c66eaa9f87a239959cf2c626ef9321124b3ba8f6`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔2004〕9号",
   "（2004年7月20日最高人民法院审判委员会第1320次会议通过　2004年7月26日最高人民法院公告公布　自2004年7月29日起施行）",
   "陕西省高级人民法院：",
   "你院陕高法〔2004〕225号《关于当事人不服人民法院驳回其申请撤销仲裁裁决的裁定申请再审，人民法院是否受理的请示》收悉。经研究，答复如下：",
   "根据《中华人民共和国仲裁法》第九条规定的精神，当事人对人民法院驳回其申请撤销仲裁裁决的裁定不服而申请再审的，人民法院不予受理。",
   "此复。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于当事人对驳回其申请撤销仲裁裁决的裁定不服而申请再审，人民法院不予受理问题的批复", category := "司法解释",
    published := "2004-07-26", effective := "2004-07-29", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff950016000824ae30840
