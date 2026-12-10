-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff95001600032a45601bd

/-! # 最高人民法院关于审理出口信用保险合同纠纷案件适用相关法律问题的批复

司法解释。最高人民法院，2013-05-02 公布，2013-05-08 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffff95001600032a45601bd` 的官方 docx，SHA-256 `47f5258958edd37dbf1225981752554c2bf805aa9af3a57c5833383adc611bc6`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔2013〕13号",
   "（2013年4月15日最高人民法院审判委员会第1575次会议通过　2013年5月2日最高人民法院公告公布　自2013年5月8日起施行）",
   "广东省高级人民法院：",
   "你院《关于出口信用保险合同法律适用问题的请示》（粤高法〔2012〕442号）收悉。经研究，批复如下：",
   "对出口信用保险合同的法律适用问题，保险法没有作出明确规定。鉴于出口信用保险的特殊性，人民法院审理出口信用保险合同纠纷案件，可以参照适用保险法的相关规定；出口信用保险合同另有约定的，从其约定。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于审理出口信用保险合同纠纷案件适用相关法律问题的批复", category := "司法解释",
    published := "2013-05-02", effective := "2013-05-08", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff95001600032a45601bd
