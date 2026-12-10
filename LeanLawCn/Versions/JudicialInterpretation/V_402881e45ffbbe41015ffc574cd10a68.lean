-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc574cd10a68
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f216bf96b1ae6
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf616a602c1

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffc574cd10a68

/-! # 最高人民法院关于审理行政许可案件若干问题的规定：引用的法律后来修订过，对照当时的版本

本文件 2009-12-14 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国行政许可法》3 处。本文件公布时施行的是2003-08-27 公布、2004-07-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf616a602c1`）。 -/
def then_D_ff8080816f135f46016f216bf96b1ae6 : List Ref :=
  [{ fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第二十六条第二款", target := .para 26 2 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第八条第二款", target := .para 8 2 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第十二条第（二）项", target := .itemOfArticle 12 2 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8080816f135f46016f216bf96b1ae6_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf616a602c1.skeleton then_D_ff8080816f135f46016f216bf96b1ae6 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8080816f135f46016f216bf96b1ae6_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc574cd10a68.articles then_D_ff8080816f135f46016f216bf96b1ae6 = true := by decide +kernel

/-- 第26条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff8080816f135f46016f216bf96b1ae6_a26_same : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf616a602c1.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f216bf96b1ae6.articles 26 26 = true := by decide +kernel

/-- 第8条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff8080816f135f46016f216bf96b1ae6_a8_same : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf616a602c1.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f216bf96b1ae6.articles 8 8 = true := by decide +kernel

/-- 第12条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff8080816f135f46016f216bf96b1ae6_a12_same : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf616a602c1.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f216bf96b1ae6.articles 12 12 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffc574cd10a68
