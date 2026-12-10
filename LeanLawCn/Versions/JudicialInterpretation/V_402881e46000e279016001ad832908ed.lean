-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e46000e279016001ad832908ed
import LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf5cb610159

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e46000e279016001ad832908ed

/-! # 最高人民法院关于适用《中华人民共和国海事诉讼特别程序法》若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2003-01-06 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国海商法》2 处。本文件公布时施行的是1992-11-07 公布、1993-07-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf5cb610159`）。 -/
def then_D_1349e6aadd4947fe83ff811739825d3c : List Ref :=
  [{ fromArticle := 40, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国海商法》第八十八条", target := .article 88 },
   { fromArticle := 61, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国海商法》第一百七十条", target := .article 170 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_1349e6aadd4947fe83ff811739825d3c_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf5cb610159.skeleton then_D_1349e6aadd4947fe83ff811739825d3c = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_1349e6aadd4947fe83ff811739825d3c_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e46000e279016001ad832908ed.articles then_D_1349e6aadd4947fe83ff811739825d3c = true := by decide +kernel

/-- 第88条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_1349e6aadd4947fe83ff811739825d3c_a88_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf5cb610159.articles LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c.articles 88 = true := by decide +kernel

/-- 第170条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_1349e6aadd4947fe83ff811739825d3c_a170_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf5cb610159.articles LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c.articles 170 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e46000e279016001ad832908ed
