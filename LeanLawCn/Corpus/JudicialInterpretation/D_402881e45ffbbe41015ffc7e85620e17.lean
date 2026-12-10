-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc7e85620e17

/-! # 最高人民法院关于如何认定国有控股、参股股份有限公司中的国有公司、企业人员的解释

司法解释。最高人民法院，2005-08-01 公布，2005-08-11 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffbbe41015ffc7e85620e17` 的官方 docx，SHA-256 `fe6cfd7818c34a5ab84c8d7af2ae02df3e2484a3c2505118b9a87f14b85462a3`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔2005〕10号",
   "（2005年7月31日最高人民法院审判委员会第1359次会议通过　2005年8月1日最高人民法院公告公布　自2005年8月11日起施行）",
   "为准确认定刑法分则第三章第三节中的国有公司、企业人员，现对国有控股、参股的股份有限公司中的国有公司、企业人员解释如下：",
   "国有公司、企业委派到国有控股、参股公司从事公务的人员，以国有公司、企业人员论。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于如何认定国有控股、参股股份有限公司中的国有公司、企业人员的解释", category := "司法解释",
    published := "2005-08-01", effective := "2005-08-11", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc7e85620e17
