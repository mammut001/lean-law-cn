-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbfd7a6c0374
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_xingfa20151101

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffbfd7a6c0374

/-! # 最高人民法院、最高人民检察院关于办理扰乱无线电通讯管理秩序等刑事案件适用法律若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2017-06-27 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》8 处。本文件公布时施行的是2015-08-29 公布、2015-11-01 施行的版本（`LeanLawCn.History.Law.H_xingfa20151101`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十八条第一款", target := .para 288 1 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十八条第一款", target := .para 288 1 },
   { fromArticle := 2, fromPara := 1, fromItem := 9, piece := 1, text := "第二百八十八条", target := .article 288 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十八条第一款", target := .para 288 1 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十五条", target := .article 225 },
   { fromArticle := 4, fromPara := 2, fromItem := 0, piece := 5, text := "第二百二十五条", target := .article 225 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第三百九十七条", target := .article 397 },
   { fromArticle := 7, fromPara := 2, fromItem := 0, piece := 1, text := "第四百一十七条", target := .article 417 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa20151101.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbfd7a6c0374.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第288条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a288_same : sameText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 288 288 = true := by decide +kernel

/-- 第225条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a225_same : sameText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 225 225 = true := by decide +kernel

/-- 第397条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a397_same : sameText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 397 397 = true := by decide +kernel

/-- 第417条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a417_same : sameText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 417 417 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffbfd7a6c0374
