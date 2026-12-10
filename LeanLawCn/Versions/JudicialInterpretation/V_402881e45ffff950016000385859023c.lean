-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff950016000385859023c
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_xingfa19991225

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffff950016000385859023c

/-! # 最高人民法院关于适用财产刑若干问题的规定：引用的法律后来修订过，对照当时的版本

本文件 2000-12-13 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》5 处。本文件公布时施行的是1999-12-25 公布、1999-12-25 施行的版本（`LeanLawCn.History.Law.H_xingfa19991225`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第五十三条", target := .article 53 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第五十三条", target := .article 53 },
   { fromArticle := 6, fromPara := 2, fromItem := 0, piece := 1, text := "第五十三条", target := .article 53 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第六十条", target := .article 60 },
   { fromArticle := 11, fromPara := 2, fromItem := 0, piece := 1, text := "第三百一十四条", target := .article 314 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa19991225.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff950016000385859023c.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第53条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a53_changed : changedText LeanLawCn.History.Law.H_xingfa19991225.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 53 = true := by decide +kernel

/-- 第60条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a60_same : sameText LeanLawCn.History.Law.H_xingfa19991225.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 60 60 = true := by decide +kernel

/-- 第314条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a314_same : sameText LeanLawCn.History.Law.H_xingfa19991225.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 314 314 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffff950016000385859023c
