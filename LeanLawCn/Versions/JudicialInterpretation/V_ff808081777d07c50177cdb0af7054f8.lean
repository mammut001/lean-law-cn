-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d07c50177cdb0af7054f8
import LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf5cb610159

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff808081777d07c50177cdb0af7054f8

/-! # 最高人民法院关于审理涉船员纠纷案件若干问题的规定：引用的法律后来修订过，对照当时的版本

本文件 2020-09-27 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国海商法》2 处。本文件公布时施行的是1992-11-07 公布、1993-07-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf5cb610159`）。 -/
def then_D_1349e6aadd4947fe83ff811739825d3c : List Ref :=
  [{ fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国海商法》第二十八条", target := .article 28 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国海商法》第二十八条", target := .article 28 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_1349e6aadd4947fe83ff811739825d3c_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf5cb610159.skeleton then_D_1349e6aadd4947fe83ff811739825d3c = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_1349e6aadd4947fe83ff811739825d3c_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d07c50177cdb0af7054f8.articles then_D_1349e6aadd4947fe83ff811739825d3c = true := by decide +kernel

/-- 第28条：当时的全文，一字不差就是现行版本的第27条。 -/
theorem D_1349e6aadd4947fe83ff811739825d3c_a28_moved_a27 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf5cb610159.articles LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c.articles 28 27 = true := by decide +kernel

/-- 第28条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_1349e6aadd4947fe83ff811739825d3c_a28_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf5cb610159.articles LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c.articles 28 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff808081777d07c50177cdb0af7054f8
