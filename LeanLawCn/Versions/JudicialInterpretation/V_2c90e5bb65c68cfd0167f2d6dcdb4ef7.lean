-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_2c90e5bb65c68cfd0167f2d6dcdb4ef7
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05

namespace LeanLawCn.Versions.JudicialInterpretation.V_2c90e5bb65c68cfd0167f2d6dcdb4ef7

/-! # 最高人民法院关于人民法院办理仲裁裁决执行案件若干问题的规定：引用的法律后来修订过，对照当时的版本

本文件 2018-02-22 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国民事诉讼法》8 处。本文件公布时施行的是2017-06-27 公布、2017-07-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05`）。 -/
def then_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 2, fromPara := 2, fromItem := 0, piece := 1, text := "第三十八条", target := .article 38 },
   { fromArticle := 7, fromPara := 2, fromItem := 0, piece := 1, text := "第一百条", target := .article 100 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第二百三十七条第二款", target := .para 237 2 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第二百三十七条第二款", target := .para 237 2 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第二百三十七条第二款第二项", target := .item 237 2 2 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第二百三十七条第二款第三项", target := .item 237 2 3 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第二百三十七条第二款第四项", target := .item 237 2 4 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第二百三十七条第二款第五项", target := .item 237 2 5 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.skeleton then_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_2c90e5bb65c68cfd0167f2d6dcdb4ef7.articles then_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 第38条：当时的全文，一字不差就是现行版本的第39条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a38_moved_a39 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 38 39 = true := by decide +kernel

/-- 第38条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a38_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 38 = true := by decide +kernel

/-- 第100条：当时的全文，一字不差就是现行版本的第103条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a100_moved_a103 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 100 103 = true := by decide +kernel

/-- 第100条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a100_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 100 = true := by decide +kernel

/-- 第237条：当时的全文，一字不差就是现行版本的第248条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a237_moved_a248 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 237 248 = true := by decide +kernel

/-- 第237条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a237_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 237 = true := by decide +kernel

/-- 引用《最高人民法院关于适用《中华人民共和国民事诉讼法》的解释》1 处。本文件公布时施行的是2015-01-30 公布、2015-02-04 施行的版本（`LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357`）。 -/
def then_D_ff80818181cdceb30181d801c31c4070 : List Ref :=
  [{ fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》第四百九十四条", target := .article 494 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff80818181cdceb30181d801c31c4070_found : unresolved LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357.skeleton then_D_ff80818181cdceb30181d801c31c4070 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff80818181cdceb30181d801c31c4070_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_2c90e5bb65c68cfd0167f2d6dcdb4ef7.articles then_D_ff80818181cdceb30181d801c31c4070 = true := by decide +kernel

/-- 第494条：当时的全文，一字不差就是现行版本的第492条。 -/
theorem D_ff80818181cdceb30181d801c31c4070_a494_moved_a492 : sameText LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357.articles LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070.articles 494 492 = true := by decide +kernel

/-- 第494条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff80818181cdceb30181d801c31c4070_a494_changed : changedText LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357.articles LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070.articles 494 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_2c90e5bb65c68cfd0167f2d6dcdb4ef7
