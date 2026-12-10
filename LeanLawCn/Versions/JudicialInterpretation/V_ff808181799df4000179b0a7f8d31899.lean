-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179b0a7f8d31899
import LeanLawCn.Corpus.Law.D_ff8081817f072a2e017f0ae1a7f600f0
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf6f8a3050f

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff808181799df4000179b0a7f8d31899

/-! # 最高人民法院关于在民事审判工作中适用《中华人民共和国工会法》若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2020-12-29 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国工会法》7 处。本文件公布时施行的是2009-08-27 公布、2009-08-27 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf6f8a3050f`）。 -/
def then_D_ff8081817f072a2e017f0ae1a7f600f0 : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第十八条", target := .article 18 },
   { fromArticle := 2, fromPara := 2, fromItem := 0, piece := 1, text := "第十八条", target := .article 18 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第四十三条", target := .article 43 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第四十三条", target := .article 43 },
   { fromArticle := 4, fromPara := 2, fromItem := 0, piece := 1, text := "第四十二条第一款第（二）项", target := .item 42 1 2 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第四十三条", target := .article 43 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第五十二条", target := .article 52 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081817f072a2e017f0ae1a7f600f0_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf6f8a3050f.skeleton then_D_ff8081817f072a2e017f0ae1a7f600f0 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081817f072a2e017f0ae1a7f600f0_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179b0a7f8d31899.articles then_D_ff8081817f072a2e017f0ae1a7f600f0 = true := by decide +kernel

/-- 第18条：当时的全文，一字不差就是现行版本的第19条。 -/
theorem D_ff8081817f072a2e017f0ae1a7f600f0_a18_moved_a19 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf6f8a3050f.articles LeanLawCn.Corpus.Law.D_ff8081817f072a2e017f0ae1a7f600f0.articles 18 19 = true := by decide +kernel

/-- 第18条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081817f072a2e017f0ae1a7f600f0_a18_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf6f8a3050f.articles LeanLawCn.Corpus.Law.D_ff8081817f072a2e017f0ae1a7f600f0.articles 18 = true := by decide +kernel

/-- 第43条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081817f072a2e017f0ae1a7f600f0_a43_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf6f8a3050f.articles LeanLawCn.Corpus.Law.D_ff8081817f072a2e017f0ae1a7f600f0.articles 43 = true := by decide +kernel

/-- 第42条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081817f072a2e017f0ae1a7f600f0_a42_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf6f8a3050f.articles LeanLawCn.Corpus.Law.D_ff8081817f072a2e017f0ae1a7f600f0.articles 42 = true := by decide +kernel

/-- 第52条：当时的全文，一字不差就是现行版本的第53条。 -/
theorem D_ff8081817f072a2e017f0ae1a7f600f0_a52_moved_a53 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf6f8a3050f.articles LeanLawCn.Corpus.Law.D_ff8081817f072a2e017f0ae1a7f600f0.articles 52 53 = true := by decide +kernel

/-- 第52条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081817f072a2e017f0ae1a7f600f0_a52_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf6f8a3050f.articles LeanLawCn.Corpus.Law.D_ff8081817f072a2e017f0ae1a7f600f0.articles 52 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff808181799df4000179b0a7f8d31899
