-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e46000e2790160017031bc04b0
import LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf66c9d03e3

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e46000e2790160017031bc04b0

/-! # 最高人民法院关于审理侵犯专利权纠纷案件应用法律若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2009-12-28 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国专利法》14 处。本文件公布时施行的是2008-12-27 公布、2009-10-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf66c9d03e3`）。 -/
def then_D_ff808081752b7d430175e4651cbd1547 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第五十九条第一款", target := .para 59 1 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第五十九条第一款", target := .para 59 1 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第五十九条第二款", target := .para 59 2 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第十一条", target := .article 11 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 3, text := "第十一条", target := .article 11 },
   { fromArticle := 12, fromPara := 2, fromItem := 0, piece := 1, text := "第十一条", target := .article 11 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第十一条", target := .article 11 },
   { fromArticle := 13, fromPara := 2, fromItem := 0, piece := 1, text := "第十一条", target := .article 11 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第六十二条", target := .article 62 },
   { fromArticle := 14, fromPara := 2, fromItem := 0, piece := 1, text := "第六十二条", target := .article 62 },
   { fromArticle := 15, fromPara := 2, fromItem := 0, piece := 1, text := "第六十九条第（二）项", target := .itemOfArticle 69 2 },
   { fromArticle := 15, fromPara := 3, fromItem := 0, piece := 1, text := "第六十九条第（二）项", target := .itemOfArticle 69 2 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第六十五条第一款", target := .para 65 1 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第六十一条第一款", target := .para 61 1 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808081752b7d430175e4651cbd1547_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf66c9d03e3.skeleton then_D_ff808081752b7d430175e4651cbd1547 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808081752b7d430175e4651cbd1547_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e46000e2790160017031bc04b0.articles then_D_ff808081752b7d430175e4651cbd1547 = true := by decide +kernel

/-- 第59条：当时的全文，一字不差就是现行版本的第64条。 -/
theorem D_ff808081752b7d430175e4651cbd1547_a59_moved_a64 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf66c9d03e3.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547.articles 59 64 = true := by decide +kernel

/-- 第59条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808081752b7d430175e4651cbd1547_a59_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf66c9d03e3.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547.articles 59 = true := by decide +kernel

/-- 第11条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808081752b7d430175e4651cbd1547_a11_same : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf66c9d03e3.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547.articles 11 11 = true := by decide +kernel

/-- 第62条：当时的全文，一字不差就是现行版本的第67条。 -/
theorem D_ff808081752b7d430175e4651cbd1547_a62_moved_a67 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf66c9d03e3.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547.articles 62 67 = true := by decide +kernel

/-- 第62条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808081752b7d430175e4651cbd1547_a62_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf66c9d03e3.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547.articles 62 = true := by decide +kernel

/-- 第69条：当时的全文，一字不差就是现行版本的第75条。 -/
theorem D_ff808081752b7d430175e4651cbd1547_a69_moved_a75 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf66c9d03e3.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547.articles 69 75 = true := by decide +kernel

/-- 第69条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808081752b7d430175e4651cbd1547_a69_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf66c9d03e3.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547.articles 69 = true := by decide +kernel

/-- 第65条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808081752b7d430175e4651cbd1547_a65_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf66c9d03e3.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547.articles 65 = true := by decide +kernel

/-- 第61条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808081752b7d430175e4651cbd1547_a61_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf66c9d03e3.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547.articles 61 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e46000e2790160017031bc04b0
