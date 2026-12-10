-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc9e3aa010c1
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_xingfa19971001

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffc9e3aa010c1

/-! # 最高人民法院关于审理骗购外汇、非法买卖外汇刑事案件具体应用法律若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 1998-08-28 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》9 处。本文件公布时施行的是1997-03-14 公布、1997-10-01 施行的版本（`LeanLawCn.History.Law.H_xingfa19971001`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第三章第二节", target := .chapterSection 2 3 2 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 3, text := "第一百九十条", target := .article 190 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 5, text := "第一百九十一条", target := .article 191 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 7, text := "第二百零四条", target := .article 204 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十条第一款", target := .para 280 1 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十五条第（三）项", target := .itemOfArticle 225 3 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十五条第（三）项", target := .itemOfArticle 225 3 },
   { fromArticle := 4, fromPara := 2, fromItem := 0, piece := 1, text := "第二百二十五条第（三）项", target := .itemOfArticle 225 3 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第六十四条", target := .article 64 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa19971001.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc9e3aa010c1.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第190条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a190_changed : changedText LeanLawCn.History.Law.H_xingfa19971001.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 190 = true := by decide +kernel

/-- 第191条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a191_changed : changedText LeanLawCn.History.Law.H_xingfa19971001.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 191 = true := by decide +kernel

/-- 第204条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a204_same : sameText LeanLawCn.History.Law.H_xingfa19971001.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 204 204 = true := by decide +kernel

/-- 第280条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a280_changed : changedText LeanLawCn.History.Law.H_xingfa19971001.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 280 = true := by decide +kernel

/-- 第225条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a225_changed : changedText LeanLawCn.History.Law.H_xingfa19971001.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 225 = true := by decide +kernel

/-- 第64条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a64_same : sameText LeanLawCn.History.Law.H_xingfa19971001.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 64 64 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffc9e3aa010c1
