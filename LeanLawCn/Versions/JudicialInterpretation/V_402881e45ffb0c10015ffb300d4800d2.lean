-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb0c10015ffb300d4800d2
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_xingfa20110501

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffb0c10015ffb300d4800d2

/-! # 最高人民法院、最高人民检察院关于办理渎职刑事案件适用法律若干问题的解释（一）：引用的法律后来修订过，对照当时的版本

本文件 2012-12-07 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》9 处。本文件公布时施行的是2011-02-25 公布、2011-05-01 施行的版本（`LeanLawCn.History.Law.H_xingfa20110501`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第三百九十七条", target := .article 397 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 1, text := "第三百九十七条", target := .article 397 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第九章", target := .chapter 2 9 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 2, text := "第三百九十八条至第四百一十九条", target := .articleRange 398 419 },
   { fromArticle := 2, fromPara := 2, fromItem := 0, piece := 1, text := "第九章", target := .chapter 2 9 },
   { fromArticle := 2, fromPara := 2, fromItem := 0, piece := 2, text := "第三百九十八条至第四百一十九条", target := .articleRange 398 419 },
   { fromArticle := 2, fromPara := 2, fromItem := 0, piece := 4, text := "第三百九十七条", target := .article 397 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第九章", target := .chapter 2 9 },
   { fromArticle := 5, fromPara := 2, fromItem := 0, piece := 1, text := "第九章", target := .chapter 2 9 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa20110501.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb0c10015ffb300d4800d2.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第397条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a397_same : sameText LeanLawCn.History.Law.H_xingfa20110501.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 397 397 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffb0c10015ffb300d4800d2
