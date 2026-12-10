-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40d8289506e6
import LeanLawCn.Corpus.Law.D_ff808181927b083b01930c94de976c66
import LeanLawCn.History.Law.H_npc_wwbh2015

namespace LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f40d8289506e6

/-! # 中华人民共和国文物保护法实施条例：引用的法律后来修订过，对照当时的版本

本文件 2017-10-07 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国文物保护法》7 处。本文件公布时施行的是2015-04-24 公布、2015-04-24 施行的版本（`LeanLawCn.History.Law.H_npc_wwbh2015`）。 -/
def then_D_ff808181927b083b01930c94de976c66 : List Ref :=
  [{ fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第十二条", target := .article 12 },
   { fromArticle := 24, fromPara := 1, fromItem := 0, piece := 1, text := "第三十条第一款", target := .para 30 1 },
   { fromArticle := 24, fromPara := 2, fromItem := 0, piece := 1, text := "第三十条第二款", target := .para 30 2 },
   { fromArticle := 31, fromPara := 1, fromItem := 0, piece := 1, text := "第三十六条", target := .article 36 },
   { fromArticle := 57, fromPara := 1, fromItem := 0, piece := 1, text := "第六十六条第二款", target := .para 66 2 },
   { fromArticle := 62, fromPara := 1, fromItem := 0, piece := 1, text := "第六十六条", target := .article 66 },
   { fromArticle := 62, fromPara := 1, fromItem := 0, piece := 3, text := "第七十三条", target := .article 73 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181927b083b01930c94de976c66_found : unresolved LeanLawCn.History.Law.H_npc_wwbh2015.skeleton then_D_ff808181927b083b01930c94de976c66 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181927b083b01930c94de976c66_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40d8289506e6.articles then_D_ff808181927b083b01930c94de976c66 = true := by decide +kernel

/-- 第12条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181927b083b01930c94de976c66_a12_changed : changedText LeanLawCn.History.Law.H_npc_wwbh2015.articles LeanLawCn.Corpus.Law.D_ff808181927b083b01930c94de976c66.articles 12 = true := by decide +kernel

/-- 第30条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181927b083b01930c94de976c66_a30_changed : changedText LeanLawCn.History.Law.H_npc_wwbh2015.articles LeanLawCn.Corpus.Law.D_ff808181927b083b01930c94de976c66.articles 30 = true := by decide +kernel

/-- 第36条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181927b083b01930c94de976c66_a36_changed : changedText LeanLawCn.History.Law.H_npc_wwbh2015.articles LeanLawCn.Corpus.Law.D_ff808181927b083b01930c94de976c66.articles 36 = true := by decide +kernel

/-- 第66条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181927b083b01930c94de976c66_a66_changed : changedText LeanLawCn.History.Law.H_npc_wwbh2015.articles LeanLawCn.Corpus.Law.D_ff808181927b083b01930c94de976c66.articles 66 = true := by decide +kernel

/-- 第73条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181927b083b01930c94de976c66_a73_changed : changedText LeanLawCn.History.Law.H_npc_wwbh2015.articles LeanLawCn.Corpus.Law.D_ff808181927b083b01930c94de976c66.articles 73 = true := by decide +kernel

end LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f40d8289506e6
