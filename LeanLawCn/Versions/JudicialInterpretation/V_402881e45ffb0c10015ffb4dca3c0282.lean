-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb0c10015ffb4dca3c0282
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_xingfa20110501

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffb0c10015ffb4dca3c0282

/-! # 最高人民法院、最高人民检察院关于办理妨害国（边）境管理刑事案件应用法律若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2012-12-12 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》16 处。本文件公布时施行的是2011-02-25 公布、2011-05-01 施行的版本（`LeanLawCn.History.Law.H_xingfa20110501`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第三百一十八条", target := .article 318 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 1, text := "第三百一十八条第一款第（二）项", target := .item 318 1 2 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 3, text := "第三百一十八条第一款第（六）项", target := .item 318 1 6 },
   { fromArticle := 1, fromPara := 3, fromItem := 0, piece := 1, text := "第三百一十八条第一款", target := .para 318 1 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第三百一十九条第一款", target := .para 319 1 },
   { fromArticle := 2, fromPara := 2, fromItem := 0, piece := 1, text := "第三百一十九条第一款", target := .para 319 1 },
   { fromArticle := 2, fromPara := 3, fromItem := 0, piece := 1, text := "第三百一十九条第一款", target := .para 319 1 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第三百二十条", target := .article 320 },
   { fromArticle := 3, fromPara := 2, fromItem := 0, piece := 1, text := "第三百二十条", target := .article 320 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第三百二十一条第一款第（一）项", target := .item 321 1 1 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 3, text := "第三百二十一条第一款第（三）项", target := .item 321 1 3 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第三百二十二条", target := .article 322 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第六章第三节", target := .chapterSection 2 6 3 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第三百一十八条", target := .article 318 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 3, text := "第三百二十条", target := .article 320 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 5, text := "第三百二十一条", target := .article 321 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa20110501.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb0c10015ffb4dca3c0282.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第318条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a318_same : sameText LeanLawCn.History.Law.H_xingfa20110501.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 318 318 = true := by decide +kernel

/-- 第319条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a319_same : sameText LeanLawCn.History.Law.H_xingfa20110501.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 319 319 = true := by decide +kernel

/-- 第320条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a320_same : sameText LeanLawCn.History.Law.H_xingfa20110501.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 320 320 = true := by decide +kernel

/-- 第321条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a321_same : sameText LeanLawCn.History.Law.H_xingfa20110501.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 321 321 = true := by decide +kernel

/-- 第322条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a322_changed : changedText LeanLawCn.History.Law.H_xingfa20110501.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 322 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffb0c10015ffb4dca3c0282
