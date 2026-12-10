-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8080816f3e98bd016f41f4fc6a0228
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff8080816f3e98bd016f41f4fc6a0228

/-! # 最高人民法院关于审查知识产权纠纷行为保全案件适用法律若干问题的规定：引用的法律后来修订过，对照当时的版本

本文件 2018-12-12 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国民事诉讼法》8 处。本文件公布时施行的是2017-06-27 公布、2017-07-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05`）。 -/
def then_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第一百条", target := .article 100 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 3, text := "第一百零一条", target := .article 101 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第一百条", target := .article 100 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 3, text := "第一百零一条", target := .article 101 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第一百零一条", target := .article 101 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第一百零五条", target := .article 105 },
   { fromArticle := 17, fromPara := 2, fromItem := 0, piece := 1, text := "第一百零五条", target := .article 105 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "第一百零五条", target := .article 105 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.skeleton then_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8080816f3e98bd016f41f4fc6a0228.articles then_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 第100条：当时的全文，一字不差就是现行版本的第103条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a100_moved_a103 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 100 103 = true := by decide +kernel

/-- 第100条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a100_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 100 = true := by decide +kernel

/-- 第101条：当时的全文，一字不差就是现行版本的第104条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a101_moved_a104 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 101 104 = true := by decide +kernel

/-- 第101条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a101_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 101 = true := by decide +kernel

/-- 第105条：当时的全文，一字不差就是现行版本的第108条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a105_moved_a108 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 105 108 = true := by decide +kernel

/-- 第105条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a105_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 105 = true := by decide +kernel

/-- 引用《最高人民法院关于适用《中华人民共和国民事诉讼法》的解释》1 处。本文件公布时施行的是2015-01-30 公布、2015-02-04 施行的版本（`LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357`）。 -/
def then_D_ff80818181cdceb30181d801c31c4070 : List Ref :=
  [{ fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》第一百六十六条", target := .article 166 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff80818181cdceb30181d801c31c4070_found : unresolved LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357.skeleton then_D_ff80818181cdceb30181d801c31c4070 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff80818181cdceb30181d801c31c4070_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8080816f3e98bd016f41f4fc6a0228.articles then_D_ff80818181cdceb30181d801c31c4070 = true := by decide +kernel

/-- 第166条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff80818181cdceb30181d801c31c4070_a166_changed : changedText LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357.articles LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070.articles 166 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff8080816f3e98bd016f41f4fc6a0228
