-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e9784016f41d8fcdc00c2
import LeanLawCn.Corpus.Law.D_ff808181927b083b01930c94de976c66
import LeanLawCn.History.Law.H_npc_wwbh2002

namespace LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3e9784016f41d8fcdc00c2

/-! # 长城保护条例：引用的法律后来修订过，对照当时的版本

本文件 2006-10-11 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国文物保护法》4 处。本文件公布时施行的是2002-10-28 公布、2002-10-28 施行的版本（`LeanLawCn.History.Law.H_npc_wwbh2002`）。 -/
def then_D_ff808181927b083b01930c94de976c66 : List Ref :=
  [{ fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第十七条", target := .article 17 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 3, text := "第十八条", target := .article 18 },
   { fromArticle := 25, fromPara := 1, fromItem := 0, piece := 1, text := "第六十六条", target := .article 66 },
   { fromArticle := 29, fromPara := 1, fromItem := 0, piece := 1, text := "第七十六条", target := .article 76 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181927b083b01930c94de976c66_found : unresolved LeanLawCn.History.Law.H_npc_wwbh2002.skeleton then_D_ff808181927b083b01930c94de976c66 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181927b083b01930c94de976c66_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e9784016f41d8fcdc00c2.articles then_D_ff808181927b083b01930c94de976c66 = true := by decide +kernel

/-- 第17条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181927b083b01930c94de976c66_a17_changed : changedText LeanLawCn.History.Law.H_npc_wwbh2002.articles LeanLawCn.Corpus.Law.D_ff808181927b083b01930c94de976c66.articles 17 = true := by decide +kernel

/-- 第18条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181927b083b01930c94de976c66_a18_changed : changedText LeanLawCn.History.Law.H_npc_wwbh2002.articles LeanLawCn.Corpus.Law.D_ff808181927b083b01930c94de976c66.articles 18 = true := by decide +kernel

/-- 第66条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181927b083b01930c94de976c66_a66_changed : changedText LeanLawCn.History.Law.H_npc_wwbh2002.articles LeanLawCn.Corpus.Law.D_ff808181927b083b01930c94de976c66.articles 66 = true := by decide +kernel

/-- 第76条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181927b083b01930c94de976c66_a76_changed : changedText LeanLawCn.History.Law.H_npc_wwbh2002.articles LeanLawCn.Corpus.Law.D_ff808181927b083b01930c94de976c66.articles 76 = true := by decide +kernel

end LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3e9784016f41d8fcdc00c2
