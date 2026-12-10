-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc958ca21039
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_xingfa19991225

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffc958ca21039

/-! # 最高人民法院关于审理交通肇事刑事案件具体应用法律若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2000-11-15 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》7 处。本文件公布时施行的是1999-12-25 公布、1999-12-25 施行的版本（`LeanLawCn.History.Law.H_xingfa19991225`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一百三十三条", target := .article 133 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第二百三十二条", target := .article 232 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 3, text := "第二百三十四条第二款", target := .para 234 2 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第一百三十三条", target := .article 133 },
   { fromArticle := 8, fromPara := 2, fromItem := 0, piece := 1, text := "第一百三十四条", target := .article 134 },
   { fromArticle := 8, fromPara := 2, fromItem := 0, piece := 3, text := "第一百三十五条", target := .article 135 },
   { fromArticle := 8, fromPara := 2, fromItem := 0, piece := 5, text := "第二百三十三条", target := .article 233 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa19991225.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc958ca21039.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第133条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a133_same : sameText LeanLawCn.History.Law.H_xingfa19991225.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 133 133 = true := by decide +kernel

/-- 第232条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a232_same : sameText LeanLawCn.History.Law.H_xingfa19991225.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 232 232 = true := by decide +kernel

/-- 第234条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a234_same : sameText LeanLawCn.History.Law.H_xingfa19991225.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 234 234 = true := by decide +kernel

/-- 第134条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a134_changed : changedText LeanLawCn.History.Law.H_xingfa19991225.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 134 = true := by decide +kernel

/-- 第135条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a135_changed : changedText LeanLawCn.History.Law.H_xingfa19991225.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 135 = true := by decide +kernel

/-- 第233条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a233_same : sameText LeanLawCn.History.Law.H_xingfa19991225.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 233 233 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffc958ca21039
