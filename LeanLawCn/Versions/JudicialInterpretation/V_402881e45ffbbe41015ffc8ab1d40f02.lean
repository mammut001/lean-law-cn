-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc8ab1d40f02
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_xingfa19971001

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffc8ab1d40f02

/-! # 最高人民法院关于审理非法出版物刑事案件具体应用法律若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 1998-12-17 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》21 处。本文件公布时施行的是1997-03-14 公布、1997-10-01 施行的版本（`LeanLawCn.History.Law.H_xingfa19971001`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一百零三条第二款", target := .para 103 2 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 3, text := "第一百零五条第二款", target := .para 105 2 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第二百一十七条", target := .article 217 },
   { fromArticle := 2, fromPara := 1, fromItem := 1, piece := 1, text := "第二百一十七条", target := .article 217 },
   { fromArticle := 2, fromPara := 2, fromItem := 0, piece := 1, text := "第二百一十七条", target := .article 217 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第二百一十七条第（一）项", target := .itemOfArticle 217 1 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第二百一十八条", target := .article 218 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 3, text := "第二百一十八条", target := .article 218 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第二百一十七条", target := .article 217 },
   { fromArticle := 5, fromPara := 2, fromItem := 0, piece := 1, text := "第二百一十七条", target := .article 217 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第二百四十六条", target := .article 246 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第二百五十条", target := .article 250 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第三百六十三条第一款", target := .para 363 1 },
   { fromArticle := 8, fromPara := 2, fromItem := 0, piece := 1, text := "第三百六十三条第一款", target := .para 363 1 },
   { fromArticle := 8, fromPara := 3, fromItem := 0, piece := 1, text := "第三百六十三条第一款", target := .para 363 1 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第三百六十三条第二款", target := .para 363 2 },
   { fromArticle := 9, fromPara := 3, fromItem := 0, piece := 1, text := "第三百六十三条第一款", target := .para 363 1 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第三百六十四条第一款", target := .para 364 1 },
   { fromArticle := 10, fromPara := 2, fromItem := 0, piece := 1, text := "第三百六十四条第二款", target := .para 364 2 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 3, text := "第二百二十五条第（三）项", target := .itemOfArticle 225 3 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十五条第（三）项", target := .itemOfArticle 225 3 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa19971001.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc8ab1d40f02.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第103条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a103_same : sameText LeanLawCn.History.Law.H_xingfa19971001.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 103 103 = true := by decide +kernel

/-- 第105条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a105_same : sameText LeanLawCn.History.Law.H_xingfa19971001.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 105 105 = true := by decide +kernel

/-- 第217条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a217_changed : changedText LeanLawCn.History.Law.H_xingfa19971001.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 217 = true := by decide +kernel

/-- 第218条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a218_changed : changedText LeanLawCn.History.Law.H_xingfa19971001.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 218 = true := by decide +kernel

/-- 第246条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a246_changed : changedText LeanLawCn.History.Law.H_xingfa19971001.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 246 = true := by decide +kernel

/-- 第250条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a250_same : sameText LeanLawCn.History.Law.H_xingfa19971001.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 250 250 = true := by decide +kernel

/-- 第363条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a363_same : sameText LeanLawCn.History.Law.H_xingfa19971001.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 363 363 = true := by decide +kernel

/-- 第364条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a364_same : sameText LeanLawCn.History.Law.H_xingfa19971001.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 364 364 = true := by decide +kernel

/-- 第225条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a225_changed : changedText LeanLawCn.History.Law.H_xingfa19971001.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 225 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffc8ab1d40f02
