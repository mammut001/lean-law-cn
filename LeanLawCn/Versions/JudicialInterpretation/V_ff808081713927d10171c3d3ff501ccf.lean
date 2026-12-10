-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808081713927d10171c3d3ff501ccf
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_xingfa20171104

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff808081713927d10171c3d3ff501ccf

/-! # 人民检察院刑事诉讼规则：引用的法律后来修订过，对照当时的版本

本文件 2019-12-30 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》1 处。本文件公布时施行的是2017-11-04 公布、2017-11-04 施行的版本（`LeanLawCn.History.Law.H_xingfa20171104`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 492, fromPara := 1, fromItem := 1, piece := 1, text := "第四章", target := .chapter 2 4 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa20171104.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081713927d10171c3d3ff501ccf.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff808081713927d10171c3d3ff501ccf
