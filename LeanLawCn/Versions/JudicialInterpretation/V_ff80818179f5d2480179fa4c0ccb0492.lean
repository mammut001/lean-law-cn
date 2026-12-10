-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818179f5d2480179fa4c0ccb0492
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff80818179f5d2480179fa4c0ccb0492

/-! # 最高人民法院关于适用《中华人民共和国民事诉讼法》执行程序若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2020-12-29 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国民事诉讼法》10 处。本文件公布时施行的是2017-06-27 公布、2017-07-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05`）。 -/
def then_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十五条", target := .article 225 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十五条", target := .article 225 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十五条", target := .article 225 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十六条", target := .article 226 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十六条", target := .article 226 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十六条", target := .article 226 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十七条", target := .article 227 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第二百四十条", target := .article 240 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "第二百五十五条", target := .article 255 },
   { fromArticle := 26, fromPara := 1, fromItem := 0, piece := 1, text := "第二百五十五条", target := .article 255 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.skeleton then_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818179f5d2480179fa4c0ccb0492.articles then_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 第225条：当时的全文，一字不差就是现行版本的第236条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a225_moved_a236 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 225 236 = true := by decide +kernel

/-- 第225条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a225_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 225 = true := by decide +kernel

/-- 第226条：当时的全文，一字不差就是现行版本的第237条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a226_moved_a237 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 226 237 = true := by decide +kernel

/-- 第226条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a226_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 226 = true := by decide +kernel

/-- 第227条：当时的全文，一字不差就是现行版本的第238条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a227_moved_a238 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 227 238 = true := by decide +kernel

/-- 第227条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a227_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 227 = true := by decide +kernel

/-- 第240条：当时的全文，一字不差就是现行版本的第251条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a240_moved_a251 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 240 251 = true := by decide +kernel

/-- 第240条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a240_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 240 = true := by decide +kernel

/-- 第255条：当时的全文，一字不差就是现行版本的第266条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a255_moved_a266 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 255 266 = true := by decide +kernel

/-- 第255条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a255_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 255 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff80818179f5d2480179fa4c0ccb0492
