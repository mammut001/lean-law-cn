-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d07c50177cdb330855510
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff808081777d07c50177cdb330855510

/-! # 最高人民法院关于知识产权民事诉讼证据的若干规定：引用的法律后来修订过，对照当时的版本

本文件 2020-11-16 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国民事诉讼法》7 处。本文件公布时施行的是2017-06-27 公布、2017-07-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05`）。 -/
def then_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第六十五条第二款", target := .para 65 2 },
   { fromArticle := 9, fromPara := 2, fromItem := 0, piece := 2, text := "第一百一十一条", target := .article 111 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第五十九条", target := .article 59 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 3, text := "第二百六十四条", target := .article 264 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十一条", target := .article 111 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十一条", target := .article 111 },
   { fromArticle := 25, fromPara := 2, fromItem := 0, piece := 3, text := "第一百一十一条", target := .article 111 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.skeleton then_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d07c50177cdb330855510.articles then_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 第65条：当时的全文，一字不差就是现行版本的第68条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a65_moved_a68 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 65 68 = true := by decide +kernel

/-- 第65条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a65_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 65 = true := by decide +kernel

/-- 第111条：当时的全文，一字不差就是现行版本的第114条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a111_moved_a114 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 111 114 = true := by decide +kernel

/-- 第111条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a111_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 111 = true := by decide +kernel

/-- 第59条：当时的全文，一字不差就是现行版本的第62条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a59_moved_a62 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 59 62 = true := by decide +kernel

/-- 第59条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a59_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 59 = true := by decide +kernel

/-- 第264条：当时的全文，一字不差就是现行版本的第275条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a264_moved_a275 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 264 275 = true := by decide +kernel

/-- 第264条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a264_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 264 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff808081777d07c50177cdb330855510
