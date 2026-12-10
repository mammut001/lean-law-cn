-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817e8f9846017e9b04394e0115
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff8081817e8f9846017e9b04394e0115

/-! # 最高人民法院关于人民法院强制执行股权若干问题的规定：引用的法律后来修订过，对照当时的版本

本文件 2021-12-20 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国民事诉讼法》6 处。本文件公布时施行的是2017-06-27 公布、2017-07-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05`）。 -/
def then_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十四条", target := .article 224 },
   { fromArticle := 4, fromPara := 2, fromItem := 0, piece := 1, text := "第二百二十七条", target := .article 227 },
   { fromArticle := 5, fromPara := 2, fromItem := 0, piece := 1, text := "第二百二十五条", target := .article 225 },
   { fromArticle := 8, fromPara := 2, fromItem := 0, piece := 3, text := "第一百一十四条", target := .article 114 },
   { fromArticle := 11, fromPara := 2, fromItem := 0, piece := 1, text := "第一百一十一条", target := .article 111 },
   { fromArticle := 11, fromPara := 2, fromItem := 0, piece := 3, text := "第一百一十四条", target := .article 114 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.skeleton then_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817e8f9846017e9b04394e0115.articles then_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 第224条：当时的全文，一字不差就是现行版本的第235条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a224_moved_a235 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 224 235 = true := by decide +kernel

/-- 第224条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a224_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 224 = true := by decide +kernel

/-- 第227条：当时的全文，一字不差就是现行版本的第238条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a227_moved_a238 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 227 238 = true := by decide +kernel

/-- 第227条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a227_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 227 = true := by decide +kernel

/-- 第225条：当时的全文，一字不差就是现行版本的第236条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a225_moved_a236 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 225 236 = true := by decide +kernel

/-- 第225条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a225_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 225 = true := by decide +kernel

/-- 第114条：当时的全文，一字不差就是现行版本的第117条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a114_moved_a117 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 114 117 = true := by decide +kernel

/-- 第114条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a114_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 114 = true := by decide +kernel

/-- 第111条：当时的全文，一字不差就是现行版本的第114条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a111_moved_a114 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 111 114 = true := by decide +kernel

/-- 第111条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a111_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 111 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff8081817e8f9846017e9b04394e0115
