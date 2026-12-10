-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc7aabc80dcb
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177ccd29d894ded
import LeanLawCn.History.JudicialInterpretation.H_402881e46000e2790160014ab28f0181

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffc7aabc80dcb

/-! # 最高人民法院关于审理企业破产案件若干问题的规定：引用的法律后来修订过，对照当时的版本

本文件 2002-07-30 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《最高人民法院关于民事诉讼证据的若干规定》1 处。本文件公布时施行的是2001-12-21 公布、2002-04-01 施行的版本（`LeanLawCn.History.JudicialInterpretation.H_402881e46000e2790160014ab28f0181`）。 -/
def then_D_ff808081777d0c940177ccd29d894ded : List Ref :=
  [{ fromArticle := 83, fromPara := 1, fromItem := 0, piece := 1, text := "《关于民事诉讼证据的若干规定》第二十七条", target := .article 27 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808081777d0c940177ccd29d894ded_found : unresolved LeanLawCn.History.JudicialInterpretation.H_402881e46000e2790160014ab28f0181.skeleton then_D_ff808081777d0c940177ccd29d894ded = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808081777d0c940177ccd29d894ded_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc7aabc80dcb.articles then_D_ff808081777d0c940177ccd29d894ded = true := by decide +kernel

/-- 第27条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808081777d0c940177ccd29d894ded_a27_changed : changedText LeanLawCn.History.JudicialInterpretation.H_402881e46000e2790160014ab28f0181.articles LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177ccd29d894ded.articles 27 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffc7aabc80dcb
