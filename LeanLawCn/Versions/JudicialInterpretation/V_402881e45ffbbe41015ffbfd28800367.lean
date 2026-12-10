-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbfd28800367
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_xingfa20060629

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffbfd28800367

/-! # 最高人民法院、最高人民检察院关于办理与盗窃、抢劫、诈骗、抢夺机动车相关刑事案件具体应用法律若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2007-05-09 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》8 处。本文件公布时施行的是2006-06-29 公布、2006-06-29 施行的版本（`LeanLawCn.History.Law.H_xingfa20060629`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第三百一十二条", target := .article 312 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 3, text := "第三百一十二条", target := .article 312 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十条第一款", target := .para 280 1 },
   { fromArticle := 2, fromPara := 2, fromItem := 0, piece := 3, text := "第二百八十条第一款", target := .para 280 1 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第三百九十七条第一款", target := .para 397 1 },
   { fromArticle := 3, fromPara := 2, fromItem := 0, piece := 1, text := "第三百九十七条第一款", target := .para 397 1 },
   { fromArticle := 3, fromPara := 3, fromItem := 0, piece := 5, text := "第三百九十七条第一款", target := .para 397 1 },
   { fromArticle := 3, fromPara := 4, fromItem := 0, piece := 1, text := "第三百九十七条第二款", target := .para 397 2 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa20060629.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbfd28800367.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第312条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a312_changed : changedText LeanLawCn.History.Law.H_xingfa20060629.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 312 = true := by decide +kernel

/-- 第280条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a280_changed : changedText LeanLawCn.History.Law.H_xingfa20060629.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 280 = true := by decide +kernel

/-- 第397条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a397_same : sameText LeanLawCn.History.Law.H_xingfa20060629.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 397 397 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffbfd28800367
