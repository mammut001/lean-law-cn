-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e46005230d01600583bf8604ca
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.History.Law.H_npc_mss1991
import LeanLawCn.History.Law.H_npc_xss1996

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e46005230d01600583bf8604ca

/-! # 最高人民法院关于严格执行案件审理期限制度的若干规定：引用的法律后来修订过，对照当时的版本

本文件 2000-09-22 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑事诉讼法》1 处。本文件公布时施行的是1996-03-17 公布、1997-01-01 施行的版本（`LeanLawCn.History.Law.H_npc_xss1996`）。 -/
def then_D_ff8080816f135f46016f1d1b81b01351 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十六条", target := .article 126 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8080816f135f46016f1d1b81b01351_found : unresolved LeanLawCn.History.Law.H_npc_xss1996.skeleton then_D_ff8080816f135f46016f1d1b81b01351 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8080816f135f46016f1d1b81b01351_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e46005230d01600583bf8604ca.articles then_D_ff8080816f135f46016f1d1b81b01351 = true := by decide +kernel

/-- 第126条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8080816f135f46016f1d1b81b01351_a126_changed : changedText LeanLawCn.History.Law.H_npc_xss1996.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.articles 126 = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》1 处。本文件公布时施行的是1991-04-09 公布、1991-04-09 施行的版本（`LeanLawCn.History.Law.H_npc_mss1991`）。 -/
def then_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 2, fromPara := 8, fromItem := 0, piece := 1, text := "第二百五十条", target := .article 250 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.History.Law.H_npc_mss1991.skeleton then_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e46005230d01600583bf8604ca.articles then_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 第250条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a250_changed : changedText LeanLawCn.History.Law.H_npc_mss1991.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 250 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e46005230d01600583bf8604ca
