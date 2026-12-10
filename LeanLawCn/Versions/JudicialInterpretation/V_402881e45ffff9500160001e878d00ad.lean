-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff9500160001e878d00ad
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_xingfa19991225

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffff9500160001e878d00ad

/-! # 最高人民法院关于审理扰乱电信市场管理秩序案件具体应用法律若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2000-05-12 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》6 处。本文件公布时施行的是1999-12-25 公布、1999-12-25 施行的版本（`LeanLawCn.History.Law.H_xingfa19991225`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十五条第（四）项", target := .itemOfArticle 225 4 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十八条", target := .article 288 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第一百六十八条", target := .article 168 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第二百六十四条", target := .article 264 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第二百六十四条", target := .article 264 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第二百六十六条", target := .article 266 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa19991225.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffff9500160001e878d00ad.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第225条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a225_changed : changedText LeanLawCn.History.Law.H_xingfa19991225.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 225 = true := by decide +kernel

/-- 第288条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a288_changed : changedText LeanLawCn.History.Law.H_xingfa19991225.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 288 = true := by decide +kernel

/-- 第168条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a168_same : sameText LeanLawCn.History.Law.H_xingfa19991225.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 168 168 = true := by decide +kernel

/-- 第264条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a264_changed : changedText LeanLawCn.History.Law.H_xingfa19991225.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 264 = true := by decide +kernel

/-- 第266条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a266_same : sameText LeanLawCn.History.Law.H_xingfa19991225.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 266 266 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffff9500160001e878d00ad
