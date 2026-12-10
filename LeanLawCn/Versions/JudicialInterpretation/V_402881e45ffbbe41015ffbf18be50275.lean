-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbf18be50275
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_xingfa20151101

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffbf18be50275

/-! # 最高人民法院、最高人民检察院关于办理组织、利用邪教组织破坏法律实施等刑事案件适用法律若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2017-01-25 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》12 处。本文件公布时施行的是2015-08-29 公布、2015-11-01 施行的版本（`LeanLawCn.History.Law.H_xingfa20151101`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第三百条", target := .article 300 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第三百条第一款", target := .para 300 1 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第三百条第一款", target := .para 300 1 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第三百条第一款", target := .para 300 1 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第三百条第二款", target := .para 300 2 },
   { fromArticle := 9, fromPara := 2, fromItem := 1, piece := 3, text := "第三百条第一款", target := .para 300 1 },
   { fromArticle := 9, fromPara := 2, fromItem := 2, piece := 3, text := "第三百条第一款", target := .para 300 1 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第二百三十二条", target := .article 232 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 3, text := "第二百三十四条", target := .article 234 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十四条", target := .article 114 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 3, text := "第一百一十五条", target := .article 115 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第五十六条", target := .article 56 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa20151101.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbf18be50275.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第300条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a300_same : sameText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 300 300 = true := by decide +kernel

/-- 第232条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a232_same : sameText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 232 232 = true := by decide +kernel

/-- 第234条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a234_same : sameText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 234 234 = true := by decide +kernel

/-- 第114条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a114_same : sameText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 114 114 = true := by decide +kernel

/-- 第115条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a115_same : sameText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 115 115 = true := by decide +kernel

/-- 第56条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a56_same : sameText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 56 56 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffbf18be50275
