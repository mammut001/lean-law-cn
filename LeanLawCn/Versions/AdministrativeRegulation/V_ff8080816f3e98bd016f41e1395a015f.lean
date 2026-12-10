-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e98bd016f41e1395a015f
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.History.Law.H_npc_mss1991

namespace LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3e98bd016f41e1395a015f

/-! # 诉讼费用交纳办法：引用的法律后来修订过，对照当时的版本

本文件 2006-12-19 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国民事诉讼法》7 处。本文件公布时施行的是1991-04-09 公布、1991-04-09 施行的版本（`LeanLawCn.History.Law.H_npc_mss1991`）。 -/
def then_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 12, fromPara := 2, fromItem := 0, piece := 1, text := "第十一条第三款", target := .para 11 3 },
   { fromArticle := 14, fromPara := 1, fromItem := 1, piece := 1, text := "第五十五条第四款", target := .para 55 4 },
   { fromArticle := 24, fromPara := 1, fromItem := 0, piece := 1, text := "第三十六条", target := .article 36 },
   { fromArticle := 24, fromPara := 1, fromItem := 0, piece := 3, text := "第三十七条", target := .article 37 },
   { fromArticle := 24, fromPara := 1, fromItem := 0, piece := 5, text := "第三十八条", target := .article 38 },
   { fromArticle := 24, fromPara := 1, fromItem := 0, piece := 7, text := "第三十九条", target := .article 39 },
   { fromArticle := 28, fromPara := 1, fromItem := 0, piece := 1, text := "第一百三十七条", target := .article 137 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.History.Law.H_npc_mss1991.skeleton then_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e98bd016f41e1395a015f.articles then_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 第11条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a11_same : sameText LeanLawCn.History.Law.H_npc_mss1991.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 11 11 = true := by decide +kernel

/-- 第55条：当时的全文，一字不差就是现行版本的第57条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a55_moved_a57 : sameText LeanLawCn.History.Law.H_npc_mss1991.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 55 57 = true := by decide +kernel

/-- 第55条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a55_changed : changedText LeanLawCn.History.Law.H_npc_mss1991.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 55 = true := by decide +kernel

/-- 第36条：当时的全文，一字不差就是现行版本的第37条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a36_moved_a37 : sameText LeanLawCn.History.Law.H_npc_mss1991.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 36 37 = true := by decide +kernel

/-- 第36条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a36_changed : changedText LeanLawCn.History.Law.H_npc_mss1991.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 36 = true := by decide +kernel

/-- 第37条：当时的全文，一字不差就是现行版本的第38条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a37_moved_a38 : sameText LeanLawCn.History.Law.H_npc_mss1991.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 37 38 = true := by decide +kernel

/-- 第37条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a37_changed : changedText LeanLawCn.History.Law.H_npc_mss1991.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 37 = true := by decide +kernel

/-- 第38条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a38_changed : changedText LeanLawCn.History.Law.H_npc_mss1991.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 38 = true := by decide +kernel

/-- 第39条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a39_changed : changedText LeanLawCn.History.Law.H_npc_mss1991.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 39 = true := by decide +kernel

/-- 第137条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a137_changed : changedText LeanLawCn.History.Law.H_npc_mss1991.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 137 = true := by decide +kernel

end LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3e98bd016f41e1395a015f
