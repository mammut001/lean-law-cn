-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40927caf049c
import LeanLawCn.History.Law.H_npc_ldht2007
import LeanLawCn.LaborContractLaw.Skeleton

namespace LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f40927caf049c

/-! # 中华人民共和国劳动合同法实施条例：引用的法律后来修订过，对照当时的版本

本文件 2008-09-18 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国劳动合同法》21 处。本文件公布时施行的是2007-06-29 公布、2008-01-01 施行的版本（`LeanLawCn.History.Law.H_npc_ldht2007`）。 -/
def then_LaborContractLaw : List Ref :=
  [{ fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第八十二条", target := .article 82 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 3, text := "第四十七条", target := .article 47 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第八十二条", target := .article 82 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第七条", target := .article 7 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第十四条第二款", target := .para 14 2 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第十四条第二款", target := .para 14 2 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 3, text := "第十八条", target := .article 18 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第四十四条", target := .article 44 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第二十二条第二款", target := .para 22 2 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第二十二条", target := .article 22 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "第四十条", target := .article 40 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第四十七条", target := .article 47 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "第四十七条", target := .article 47 },
   { fromArticle := 25, fromPara := 1, fromItem := 0, piece := 1, text := "第八十七条", target := .article 87 },
   { fromArticle := 26, fromPara := 1, fromItem := 0, piece := 1, text := "第三十八条", target := .article 38 },
   { fromArticle := 27, fromPara := 1, fromItem := 0, piece := 1, text := "第四十七条", target := .article 47 },
   { fromArticle := 28, fromPara := 1, fromItem := 0, piece := 1, text := "第六十七条", target := .article 67 },
   { fromArticle := 29, fromPara := 1, fromItem := 0, piece := 1, text := "第六十二条", target := .article 62 },
   { fromArticle := 31, fromPara := 1, fromItem := 0, piece := 1, text := "第四十六条", target := .article 46 },
   { fromArticle := 31, fromPara := 1, fromItem := 0, piece := 3, text := "第四十七条", target := .article 47 },
   { fromArticle := 32, fromPara := 1, fromItem := 0, piece := 1, text := "第四十八条", target := .article 48 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_LaborContractLaw_found : unresolved LeanLawCn.History.Law.H_npc_ldht2007.skeleton then_LaborContractLaw = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_LaborContractLaw_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40927caf049c.articles then_LaborContractLaw = true := by decide +kernel

/-- 第82条：当时的版本和现行版本全文一字不差。 -/
theorem LaborContractLaw_a82_same : sameText LeanLawCn.History.Law.H_npc_ldht2007.articles LeanLawCn.LaborContractLaw.articles 82 82 = true := by decide +kernel

/-- 第47条：当时的版本和现行版本全文一字不差。 -/
theorem LaborContractLaw_a47_same : sameText LeanLawCn.History.Law.H_npc_ldht2007.articles LeanLawCn.LaborContractLaw.articles 47 47 = true := by decide +kernel

/-- 第7条：当时的版本和现行版本全文一字不差。 -/
theorem LaborContractLaw_a7_same : sameText LeanLawCn.History.Law.H_npc_ldht2007.articles LeanLawCn.LaborContractLaw.articles 7 7 = true := by decide +kernel

/-- 第14条：当时的版本和现行版本全文一字不差。 -/
theorem LaborContractLaw_a14_same : sameText LeanLawCn.History.Law.H_npc_ldht2007.articles LeanLawCn.LaborContractLaw.articles 14 14 = true := by decide +kernel

/-- 第18条：当时的版本和现行版本全文一字不差。 -/
theorem LaborContractLaw_a18_same : sameText LeanLawCn.History.Law.H_npc_ldht2007.articles LeanLawCn.LaborContractLaw.articles 18 18 = true := by decide +kernel

/-- 第44条：当时的版本和现行版本全文一字不差。 -/
theorem LaborContractLaw_a44_same : sameText LeanLawCn.History.Law.H_npc_ldht2007.articles LeanLawCn.LaborContractLaw.articles 44 44 = true := by decide +kernel

/-- 第22条：当时的版本和现行版本全文一字不差。 -/
theorem LaborContractLaw_a22_same : sameText LeanLawCn.History.Law.H_npc_ldht2007.articles LeanLawCn.LaborContractLaw.articles 22 22 = true := by decide +kernel

/-- 第40条：当时的版本和现行版本全文一字不差。 -/
theorem LaborContractLaw_a40_same : sameText LeanLawCn.History.Law.H_npc_ldht2007.articles LeanLawCn.LaborContractLaw.articles 40 40 = true := by decide +kernel

/-- 第87条：当时的版本和现行版本全文一字不差。 -/
theorem LaborContractLaw_a87_same : sameText LeanLawCn.History.Law.H_npc_ldht2007.articles LeanLawCn.LaborContractLaw.articles 87 87 = true := by decide +kernel

/-- 第38条：当时的版本和现行版本全文一字不差。 -/
theorem LaborContractLaw_a38_same : sameText LeanLawCn.History.Law.H_npc_ldht2007.articles LeanLawCn.LaborContractLaw.articles 38 38 = true := by decide +kernel

/-- 第67条：当时的版本和现行版本全文一字不差。 -/
theorem LaborContractLaw_a67_same : sameText LeanLawCn.History.Law.H_npc_ldht2007.articles LeanLawCn.LaborContractLaw.articles 67 67 = true := by decide +kernel

/-- 第62条：当时的版本和现行版本全文一字不差。 -/
theorem LaborContractLaw_a62_same : sameText LeanLawCn.History.Law.H_npc_ldht2007.articles LeanLawCn.LaborContractLaw.articles 62 62 = true := by decide +kernel

/-- 第46条：当时的版本和现行版本全文一字不差。 -/
theorem LaborContractLaw_a46_same : sameText LeanLawCn.History.Law.H_npc_ldht2007.articles LeanLawCn.LaborContractLaw.articles 46 46 = true := by decide +kernel

/-- 第48条：当时的版本和现行版本全文一字不差。 -/
theorem LaborContractLaw_a48_same : sameText LeanLawCn.History.Law.H_npc_ldht2007.articles LeanLawCn.LaborContractLaw.articles 48 48 = true := by decide +kernel

end LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f40927caf049c
