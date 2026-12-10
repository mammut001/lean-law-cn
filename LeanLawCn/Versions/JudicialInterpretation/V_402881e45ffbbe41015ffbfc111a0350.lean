-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbfc111a0350
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_xingfa20151101

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffbfc111a0350

/-! # 最高人民法院、最高人民检察院关于办理侵犯公民个人信息刑事案件适用法律若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2017-05-08 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》11 处。本文件公布时施行的是2015-08-29 公布、2015-11-01 施行的版本（`LeanLawCn.History.Law.H_xingfa20151101`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第二百五十三条之一", target := .article ⟨253, 1⟩ },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第二百五十三条之一", target := .article ⟨253, 1⟩ },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第二百五十三条之一", target := .article ⟨253, 1⟩ },
   { fromArticle := 3, fromPara := 2, fromItem := 0, piece := 1, text := "第二百五十三条之一", target := .article ⟨253, 1⟩ },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第二百五十三条之一第三款", target := .para ⟨253, 1⟩ 3 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第二百五十三条之一", target := .article ⟨253, 1⟩ },
   { fromArticle := 5, fromPara := 2, fromItem := 0, piece := 3, text := "第二百五十三条之一第一款", target := .para ⟨253, 1⟩ 1 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 3, text := "第二百五十三条之一", target := .article ⟨253, 1⟩ },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第二百五十三条之一", target := .article ⟨253, 1⟩ },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十七条之一", target := .article ⟨287, 1⟩ },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十六条之一", target := .article ⟨286, 1⟩ }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa20151101.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbfc111a0350.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第253条之1：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a253_1_same : sameText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles ⟨253, 1⟩ ⟨253, 1⟩ = true := by decide +kernel

/-- 第287条之1：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a287_1_same : sameText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles ⟨287, 1⟩ ⟨287, 1⟩ = true := by decide +kernel

/-- 第286条之1：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a286_1_same : sameText LeanLawCn.History.Law.H_xingfa20151101.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles ⟨286, 1⟩ ⟨286, 1⟩ = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffbfc111a0350
