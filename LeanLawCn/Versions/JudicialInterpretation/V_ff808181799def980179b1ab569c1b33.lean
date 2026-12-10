-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b1ab569c1b33
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff808181799def980179b1ab569c1b33

/-! # 最高人民法院关于适用《中华人民共和国民事诉讼法》审判监督程序若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2020-12-29 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国民事诉讼法》11 处。本文件公布时施行的是2017-06-27 公布、2017-07-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05`）。 -/
def then_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零五条", target := .article 205 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 3, text := "第二百条", target := .article 200 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零五条", target := .article 205 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第二百条第（五）项", target := .itemOfArticle 200 5 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第二百条第（十二）项", target := .itemOfArticle 200 12 },
   { fromArticle := 11, fromPara := 2, fromItem := 0, piece := 1, text := "第二百零五条", target := .article 205 },
   { fromArticle := 11, fromPara := 2, fromItem := 0, piece := 3, text := "第二百条", target := .article 200 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第二百一十一条", target := .article 211 },
   { fromArticle := 19, fromPara := 2, fromItem := 0, piece := 1, text := "第二百零七条第一款", target := .para 207 1 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "第一百九十八条", target := .article 198 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零七条", target := .article 207 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.skeleton then_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b1ab569c1b33.articles then_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 第205条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a205_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 205 = true := by decide +kernel

/-- 第200条：当时的全文，一字不差就是现行版本的第211条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a200_moved_a211 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 200 211 = true := by decide +kernel

/-- 第200条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a200_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 200 = true := by decide +kernel

/-- 第211条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a211_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 211 = true := by decide +kernel

/-- 第207条：当时的全文，一字不差就是现行版本的第218条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a207_moved_a218 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 207 218 = true := by decide +kernel

/-- 第207条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a207_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 207 = true := by decide +kernel

/-- 第198条：当时的全文，一字不差就是现行版本的第209条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a198_moved_a209 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 198 209 = true := by decide +kernel

/-- 第198条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a198_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 198 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff808181799def980179b1ab569c1b33
