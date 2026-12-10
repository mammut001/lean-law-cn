-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8080816f3e9784016f41da49ed00cb
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_xingfa20171104

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff8080816f3e9784016f41da49ed00cb

/-! # 最高人民法院关于审理走私、非法经营、非法使用兴奋剂刑事案件适用法律若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2019-11-18 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》8 处。本文件公布时施行的是2017-11-04 公布、2017-11-04 施行的版本（`LeanLawCn.History.Law.H_xingfa20171104`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一百五十一条第三款", target := .para 151 3 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 3, text := "第一百五十三条", target := .article 153 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十五条", target := .article 225 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第二百六十条之一", target := .article ⟨260, 1⟩ },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十四条之一", target := .article ⟨284, 1⟩ },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十三条", target := .article 143 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 3, text := "第一百四十四条", target := .article 144 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第三百九十七条", target := .article 397 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa20171104.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8080816f3e9784016f41da49ed00cb.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第151条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a151_same : sameText LeanLawCn.History.Law.H_xingfa20171104.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 151 151 = true := by decide +kernel

/-- 第153条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a153_same : sameText LeanLawCn.History.Law.H_xingfa20171104.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 153 153 = true := by decide +kernel

/-- 第225条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a225_same : sameText LeanLawCn.History.Law.H_xingfa20171104.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 225 225 = true := by decide +kernel

/-- 第260条之1：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a260_1_same : sameText LeanLawCn.History.Law.H_xingfa20171104.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles ⟨260, 1⟩ ⟨260, 1⟩ = true := by decide +kernel

/-- 第284条之1：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a284_1_same : sameText LeanLawCn.History.Law.H_xingfa20171104.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles ⟨284, 1⟩ ⟨284, 1⟩ = true := by decide +kernel

/-- 第143条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a143_same : sameText LeanLawCn.History.Law.H_xingfa20171104.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 143 143 = true := by decide +kernel

/-- 第144条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a144_same : sameText LeanLawCn.History.Law.H_xingfa20171104.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 144 144 = true := by decide +kernel

/-- 第397条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a397_same : sameText LeanLawCn.History.Law.H_xingfa20171104.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 397 397 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff8080816f3e9784016f41da49ed00cb
