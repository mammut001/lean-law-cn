-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc49b92708f4
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f
import LeanLawCn.History.Law.H_npc_gjpc2010

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffc49b92708f4

/-! # 最高人民法院关于人民法院赔偿委员会审理国家赔偿案件程序的规定：引用的法律后来修订过，对照当时的版本

本文件 2011-03-17 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国国家赔偿法》3 处。本文件公布时施行的是2010-04-29 公布、2010-12-01 施行的版本（`LeanLawCn.History.Law.H_npc_gjpc2010`）。 -/
def then_D_2c909fdd678bf17901678bf74c26069f : List Ref :=
  [{ fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第四章", target := .chapter 1 4 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第二十六条第二款", target := .para 26 2 },
   { fromArticle := 14, fromPara := 1, fromItem := 2, piece := 1, text := "第十九条", target := .article 19 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_2c909fdd678bf17901678bf74c26069f_found : unresolved LeanLawCn.History.Law.H_npc_gjpc2010.skeleton then_D_2c909fdd678bf17901678bf74c26069f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_2c909fdd678bf17901678bf74c26069f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc49b92708f4.articles then_D_2c909fdd678bf17901678bf74c26069f = true := by decide +kernel

/-- 第26条：当时的版本和现行版本全文一字不差。 -/
theorem D_2c909fdd678bf17901678bf74c26069f_a26_same : sameText LeanLawCn.History.Law.H_npc_gjpc2010.articles LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f.articles 26 26 = true := by decide +kernel

/-- 第19条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_2c909fdd678bf17901678bf74c26069f_a19_changed : changedText LeanLawCn.History.Law.H_npc_gjpc2010.articles LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f.articles 19 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffc49b92708f4
