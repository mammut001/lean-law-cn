-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffca3f48c1154
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_xingfa20021228

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffca3f48c1154

/-! # 最高人民法院关于审理破坏公用电信设施刑事案件具体应用法律若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2004-12-30 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》5 处。本文件公布时施行的是2002-12-28 公布、2002-12-28 施行的版本（`LeanLawCn.History.Law.H_xingfa20021228`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十四条", target := .article 124 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 3, text := "第一百二十四条第一款", target := .para 124 1 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 3, text := "第一百二十四条第一款", target := .para 124 1 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第二百七十五条", target := .article 275 },
   { fromArticle := 3, fromPara := 2, fromItem := 0, piece := 1, text := "第一百二十四条", target := .article 124 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa20021228.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffca3f48c1154.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第124条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a124_same : sameText LeanLawCn.History.Law.H_xingfa20021228.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 124 124 = true := by decide +kernel

/-- 第275条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a275_same : sameText LeanLawCn.History.Law.H_xingfa20021228.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 275 275 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffca3f48c1154
