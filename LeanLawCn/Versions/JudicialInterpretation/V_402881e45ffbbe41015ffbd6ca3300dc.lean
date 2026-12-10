-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbd6ca3300dc
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.History.Law.H_npc_mss2012

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffbd6ca3300dc

/-! # 最高人民法院关于审理民事、行政诉讼中司法赔偿案件适用法律若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2016-09-07 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国民事诉讼法》3 处。本文件公布时施行的是2012-08-31 公布、2013-01-01 施行的版本（`LeanLawCn.History.Law.H_npc_mss2012`）。 -/
def then_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 7, fromPara := 1, fromItem := 1, piece := 1, text := "第一百零五条", target := .article 105 },
   { fromArticle := 7, fromPara := 1, fromItem := 1, piece := 3, text := "第一百零七条第二款", target := .para 107 2 },
   { fromArticle := 7, fromPara := 1, fromItem := 1, piece := 5, text := "第二百三十三条", target := .article 233 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.History.Law.H_npc_mss2012.skeleton then_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbd6ca3300dc.articles then_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 第105条：当时的全文，一字不差就是现行版本的第108条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a105_moved_a108 : sameText LeanLawCn.History.Law.H_npc_mss2012.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 105 108 = true := by decide +kernel

/-- 第105条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a105_changed : changedText LeanLawCn.History.Law.H_npc_mss2012.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 105 = true := by decide +kernel

/-- 第107条：当时的全文，一字不差就是现行版本的第110条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a107_moved_a110 : sameText LeanLawCn.History.Law.H_npc_mss2012.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 107 110 = true := by decide +kernel

/-- 第107条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a107_changed : changedText LeanLawCn.History.Law.H_npc_mss2012.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 107 = true := by decide +kernel

/-- 第233条：当时的全文，一字不差就是现行版本的第244条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a233_moved_a244 : sameText LeanLawCn.History.Law.H_npc_mss2012.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 233 244 = true := by decide +kernel

/-- 第233条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a233_changed : changedText LeanLawCn.History.Law.H_npc_mss2012.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 233 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffbd6ca3300dc
