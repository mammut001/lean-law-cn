-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_ff80818179f5d3e70179fa27047a0385

/-! # 最高人民法院关于对被执行人存在银行的凭证式国库券可否采取执行措施问题的批复

司法解释。最高人民法院，2020-12-29 公布，2021-01-01 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff80818179f5d3e70179fa27047a0385` 的官方 docx，SHA-256 `ec8a30a79e2e01aafc43fcf3ca5b73b3b307aa96de5979d69226dc2ff296bd9c`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["北京市高级人民法院：",
   "你院京高法〔1997〕194号《关于对被执行人在银行的凭证式记名国库券可否采取冻结、扣划强制措施的请示》收悉。经研究，答复如下：",
   "被执行人存在银行的凭证式国库券是由被执行人交银行管理的到期偿还本息的有价证券，在性质上与银行的定期储蓄存款相似，属于被执行人的财产。依照《中华人民共和国民事诉讼法》第二百四十二条规定的精神，人民法院有权冻结、划拨被执行人存在银行的凭证式国库券。有关银行应当按照人民法院的协助执行通知书将本息划归申请执行人。",
   "此复。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于对被执行人存在银行的凭证式国库券可否采取执行措施问题的批复", category := "司法解释",
    published := "2020-12-29", effective := "2021-01-01", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_ff80818179f5d3e70179fa27047a0385
