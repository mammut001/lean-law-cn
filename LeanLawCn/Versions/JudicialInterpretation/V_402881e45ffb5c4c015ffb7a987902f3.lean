-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb5c4c015ffb7a987902f3
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf6922504bf

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffb5c4c015ffb7a987902f3

/-! # 最高人民法院、最高人民检察院关于办理非法生产、销售烟草专卖品等刑事案件具体应用法律若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2010-03-02 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》8 处。本文件公布时施行的是2009-08-27 公布、2009-08-27 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf6922504bf`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十条", target := .article 140 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 1, text := "第二百一十三条", target := .article 213 },
   { fromArticle := 1, fromPara := 3, fromItem := 0, piece := 1, text := "第二百一十四条", target := .article 214 },
   { fromArticle := 1, fromPara := 4, fromItem := 0, piece := 1, text := "第二百一十五条", target := .article 215 },
   { fromArticle := 1, fromPara := 5, fromItem := 0, piece := 1, text := "第二百二十五条", target := .article 225 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十条", target := .article 140 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十五条", target := .article 225 },
   { fromArticle := 3, fromPara := 2, fromItem := 0, piece := 1, text := "第二百二十五条", target := .article 225 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf6922504bf.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb5c4c015ffb7a987902f3.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第140条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a140_same : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf6922504bf.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 140 140 = true := by decide +kernel

/-- 第213条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a213_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf6922504bf.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 213 = true := by decide +kernel

/-- 第214条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a214_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf6922504bf.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 214 = true := by decide +kernel

/-- 第215条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a215_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf6922504bf.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 215 = true := by decide +kernel

/-- 第225条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a225_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf6922504bf.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 225 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffb5c4c015ffb7a987902f3
