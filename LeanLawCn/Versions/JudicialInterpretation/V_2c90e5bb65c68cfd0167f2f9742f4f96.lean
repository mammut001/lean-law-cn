-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_2c90e5bb65c68cfd0167f2f9742f4f96
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_xingfa20171104

namespace LeanLawCn.Versions.JudicialInterpretation.V_2c90e5bb65c68cfd0167f2f9742f4f96

/-! # 最高人民法院、最高人民检察院关于办理虚假诉讼刑事案件适用法律若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2018-09-26 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》19 处。本文件公布时施行的是2017-11-04 公布、2017-11-04 施行的版本（`LeanLawCn.History.Law.H_xingfa20171104`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第三百零七条之一第一款", target := .para ⟨307, 1⟩ 1 },
   { fromArticle := 1, fromPara := 3, fromItem := 0, piece := 1, text := "第三百零七条之一第一款", target := .para ⟨307, 1⟩ 1 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第三百零七条之一第一款", target := .para ⟨307, 1⟩ 1 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第三百零七条之一第一款", target := .para ⟨307, 1⟩ 1 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第三百零七条之一第一款", target := .para ⟨307, 1⟩ 1 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第三百零七条之一", target := .article ⟨307, 1⟩ },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 2, text := "前三款", target := .para ⟨307, 1⟩ 1 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 2, text := "前三款", target := .para ⟨307, 1⟩ 2 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 2, text := "前三款", target := .para ⟨307, 1⟩ 3 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第三百零七条之一", target := .article ⟨307, 1⟩ },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 2, text := "前三款", target := .para ⟨307, 1⟩ 1 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 2, text := "前三款", target := .para ⟨307, 1⟩ 2 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 2, text := "前三款", target := .para ⟨307, 1⟩ 3 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十条", target := .article 280 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 3, text := "第三百零七条", target := .article 307 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第三百零七条之一第一款", target := .para ⟨307, 1⟩ 1 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第三百零七条之一第一款", target := .para ⟨307, 1⟩ 1 },
   { fromArticle := 9, fromPara := 2, fromItem := 0, piece := 1, text := "第三百零七条之一第一款", target := .para ⟨307, 1⟩ 1 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第三百零七条之一第四款", target := .para ⟨307, 1⟩ 4 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa20171104.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_2c90e5bb65c68cfd0167f2f9742f4f96.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第307条之1：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a307_1_same : sameText LeanLawCn.History.Law.H_xingfa20171104.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles ⟨307, 1⟩ ⟨307, 1⟩ = true := by decide +kernel

/-- 第280条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a280_same : sameText LeanLawCn.History.Law.H_xingfa20171104.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 280 280 = true := by decide +kernel

/-- 第307条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a307_same : sameText LeanLawCn.History.Law.H_xingfa20171104.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 307 307 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_2c90e5bb65c68cfd0167f2f9742f4f96
