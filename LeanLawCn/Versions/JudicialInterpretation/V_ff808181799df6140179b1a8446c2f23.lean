-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179b1a8446c2f23
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff808181799df6140179b1a8446c2f23

/-! # 最高人民法院关于审理消费民事公益诉讼案件适用法律若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2020-12-29 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《最高人民法院关于适用《中华人民共和国民事诉讼法》的解释》1 处。本文件公布时施行的是2015-01-30 公布、2015-02-04 施行的版本（`LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357`）。 -/
def then_D_ff80818181cdceb30181d801c31c4070 : List Ref :=
  [{ fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》第二百八十五条", target := .article 285 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff80818181cdceb30181d801c31c4070_found : unresolved LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357.skeleton then_D_ff80818181cdceb30181d801c31c4070 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff80818181cdceb30181d801c31c4070_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179b1a8446c2f23.articles then_D_ff80818181cdceb30181d801c31c4070 = true := by decide +kernel

/-- 第285条：当时的全文，一字不差就是现行版本的第283条。 -/
theorem D_ff80818181cdceb30181d801c31c4070_a285_moved_a283 : sameText LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357.articles LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070.articles 285 283 = true := by decide +kernel

/-- 第285条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff80818181cdceb30181d801c31c4070_a285_changed : changedText LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357.articles LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070.articles 285 = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》6 处。本文件公布时施行的是2017-06-27 公布、2017-07-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05`）。 -/
def then_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 4, fromPara := 1, fromItem := 1, piece := 1, text := "第一百二十一条", target := .article 121 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第八十一条", target := .article 81 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十九条", target := .article 119 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十九条", target := .article 119 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十九条", target := .article 119 },
   { fromArticle := 16, fromPara := 2, fromItem := 0, piece := 1, text := "第一百一十九条", target := .article 119 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.skeleton then_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179b1a8446c2f23.articles then_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 第121条：当时的全文，一字不差就是现行版本的第124条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a121_moved_a124 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 121 124 = true := by decide +kernel

/-- 第121条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a121_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 121 = true := by decide +kernel

/-- 第81条：当时的全文，一字不差就是现行版本的第84条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a81_moved_a84 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 81 84 = true := by decide +kernel

/-- 第81条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a81_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 81 = true := by decide +kernel

/-- 第119条：当时的全文，一字不差就是现行版本的第122条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a119_moved_a122 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 119 122 = true := by decide +kernel

/-- 第119条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a119_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 119 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff808181799df6140179b1a8446c2f23
