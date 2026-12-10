-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d07c50177cce25a2d5386
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff808081777d07c50177cce25a2d5386

/-! # 最高人民法院关于证券纠纷代表人诉讼若干问题的规定：引用的法律后来修订过，对照当时的版本

本文件 2020-07-30 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国民事诉讼法》5 处。本文件公布时施行的是2017-06-27 公布、2017-07-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05`）。 -/
def then_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 1, fromPara := 2, fromItem := 0, piece := 1, text := "第五十三条", target := .article 53 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 3, text := "第五十四条", target := .article 54 },
   { fromArticle := 5, fromPara := 1, fromItem := 1, piece := 1, text := "第一百一十九条", target := .article 119 },
   { fromArticle := 31, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十五条", target := .article 225 },
   { fromArticle := 32, fromPara := 1, fromItem := 0, piece := 1, text := "第五十四条第一款", target := .para 54 1 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.skeleton then_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d07c50177cce25a2d5386.articles then_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 第53条：当时的全文，一字不差就是现行版本的第56条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a53_moved_a56 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 53 56 = true := by decide +kernel

/-- 第53条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a53_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 53 = true := by decide +kernel

/-- 第54条：当时的全文，一字不差就是现行版本的第57条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a54_moved_a57 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 54 57 = true := by decide +kernel

/-- 第54条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a54_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 54 = true := by decide +kernel

/-- 第119条：当时的全文，一字不差就是现行版本的第122条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a119_moved_a122 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 119 122 = true := by decide +kernel

/-- 第119条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a119_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 119 = true := by decide +kernel

/-- 第225条：当时的全文，一字不差就是现行版本的第236条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a225_moved_a236 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 225 236 = true := by decide +kernel

/-- 第225条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a225_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 225 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff808081777d07c50177cce25a2d5386
