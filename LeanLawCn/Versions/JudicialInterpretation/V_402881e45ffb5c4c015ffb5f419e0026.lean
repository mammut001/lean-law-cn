-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb5c4c015ffb5f419e0026
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357
import LeanLawCn.History.Law.H_npc_mss2012

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffb5c4c015ffb5f419e0026

/-! # 最高人民法院关于民事审判监督程序严格依法适用指令再审和发回重审若干问题的规定：引用的法律后来修订过，对照当时的版本

本文件 2015-02-16 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国民事诉讼法》7 处。本文件公布时施行的是2012-08-31 公布、2013-01-01 施行的版本（`LeanLawCn.History.Law.H_npc_mss2012`）。 -/
def then_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第二百条", target := .article 200 },
   { fromArticle := 2, fromPara := 1, fromItem := 1, piece := 1, text := "第二百条第（四）项、第（五）项或者第（九）项", target := .itemOfArticle 200 4 },
   { fromArticle := 2, fromPara := 1, fromItem := 1, piece := 1, text := "第二百条第（四）项、第（五）项或者第（九）项", target := .itemOfArticle 200 5 },
   { fromArticle := 2, fromPara := 1, fromItem := 1, piece := 1, text := "第二百条第（四）项、第（五）项或者第（九）项", target := .itemOfArticle 200 9 },
   { fromArticle := 2, fromPara := 2, fromItem := 0, piece := 1, text := "第二百条", target := .article 200 },
   { fromArticle := 2, fromPara := 3, fromItem := 0, piece := 1, text := "第一百九十八条第二款", target := .para 198 2 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第一百七十条第一款第（四）项", target := .item 170 1 4 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.History.Law.H_npc_mss2012.skeleton then_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb5c4c015ffb5f419e0026.articles then_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 第200条：当时的全文，一字不差就是现行版本的第211条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a200_moved_a211 : sameText LeanLawCn.History.Law.H_npc_mss2012.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 200 211 = true := by decide +kernel

/-- 第200条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a200_changed : changedText LeanLawCn.History.Law.H_npc_mss2012.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 200 = true := by decide +kernel

/-- 第198条：当时的全文，一字不差就是现行版本的第209条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a198_moved_a209 : sameText LeanLawCn.History.Law.H_npc_mss2012.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 198 209 = true := by decide +kernel

/-- 第198条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a198_changed : changedText LeanLawCn.History.Law.H_npc_mss2012.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 198 = true := by decide +kernel

/-- 第170条：当时的全文，一字不差就是现行版本的第177条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a170_moved_a177 : sameText LeanLawCn.History.Law.H_npc_mss2012.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 170 177 = true := by decide +kernel

/-- 第170条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a170_changed : changedText LeanLawCn.History.Law.H_npc_mss2012.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 170 = true := by decide +kernel

/-- 引用《最高人民法院关于适用《中华人民共和国民事诉讼法》的解释》1 处。本文件公布时施行的是2015-01-30 公布、2015-02-04 施行的版本（`LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357`）。 -/
def then_D_ff80818181cdceb30181d801c31c4070 : List Ref :=
  [{ fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "《关于适用〈中华人民共和国民事诉讼法〉的解释》第二百五十二条", target := .article 252 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff80818181cdceb30181d801c31c4070_found : unresolved LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357.skeleton then_D_ff80818181cdceb30181d801c31c4070 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff80818181cdceb30181d801c31c4070_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb5c4c015ffb5f419e0026.articles then_D_ff80818181cdceb30181d801c31c4070 = true := by decide +kernel

/-- 第252条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff80818181cdceb30181d801c31c4070_a252_changed : changedText LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357.articles LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070.articles 252 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffb5c4c015ffb5f419e0026
