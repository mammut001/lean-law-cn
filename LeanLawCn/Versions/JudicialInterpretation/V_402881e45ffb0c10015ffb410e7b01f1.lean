-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb0c10015ffb410e7b01f1
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.History.Law.H_npc_mss2012

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffb0c10015ffb410e7b01f1

/-! # 最高人民法院关于刑事裁判涉财产部分执行的若干规定：引用的法律后来修订过，对照当时的版本

本文件 2014-10-30 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国民事诉讼法》1 处。本文件公布时施行的是2012-08-31 公布、2013-01-01 施行的版本（`LeanLawCn.History.Law.H_npc_mss2012`）。 -/
def then_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十五条", target := .article 225 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.History.Law.H_npc_mss2012.skeleton then_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb0c10015ffb410e7b01f1.articles then_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 第225条：当时的全文，一字不差就是现行版本的第236条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a225_moved_a236 : sameText LeanLawCn.History.Law.H_npc_mss2012.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 225 236 = true := by decide +kernel

/-- 第225条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a225_changed : changedText LeanLawCn.History.Law.H_npc_mss2012.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 225 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffb0c10015ffb410e7b01f1
