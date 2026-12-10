-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffca1ebab111d
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_xingfa20110501

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffca1ebab111d

/-! # 最高人民法院关于审理破坏草原资源刑事案件应用法律若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2012-11-02 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》8 处。本文件公布时施行的是2011-02-25 公布、2011-05-01 施行的版本（`LeanLawCn.History.Law.H_xingfa20110501`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十二条", target := .article 342 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十二条", target := .article 342 },
   { fromArticle := 2, fromPara := 2, fromItem := 0, piece := 1, text := "第三百四十二条", target := .article 342 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第四百一十条", target := .article 410 },
   { fromArticle := 3, fromPara := 2, fromItem := 0, piece := 1, text := "第四百一十条", target := .article 410 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第二百七十七条", target := .article 277 },
   { fromArticle := 4, fromPara := 2, fromItem := 0, piece := 1, text := "第二百七十八条", target := .article 278 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十二条", target := .article 342 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa20110501.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffca1ebab111d.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第342条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a342_same : sameText LeanLawCn.History.Law.H_xingfa20110501.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 342 342 = true := by decide +kernel

/-- 第410条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a410_same : sameText LeanLawCn.History.Law.H_xingfa20110501.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 410 410 = true := by decide +kernel

/-- 第277条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a277_changed : changedText LeanLawCn.History.Law.H_xingfa20110501.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 277 = true := by decide +kernel

/-- 第278条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a278_same : sameText LeanLawCn.History.Law.H_xingfa20110501.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 278 278 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffca1ebab111d
