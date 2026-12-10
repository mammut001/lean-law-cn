-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40e1456008e8
import LeanLawCn.Corpus.Law.D_ff80818185567186018562ddd6a70690
import LeanLawCn.History.Law.H_npc_ysdw2009

namespace LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f40e1456008e8

/-! # 中华人民共和国陆生野生动物保护实施条例：引用的法律后来修订过，对照当时的版本

本文件 2016-02-06 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国野生动物保护法》5 处。本文件公布时施行的是2009-08-27 公布、2009-08-27 施行的版本（`LeanLawCn.History.Law.H_npc_ysdw2009`）。 -/
def then_D_ff80818185567186018562ddd6a70690 : List Ref :=
  [{ fromArticle := 33, fromPara := 1, fromItem := 0, piece := 1, text := "《野生动物保护法》第三十二条", target := .article 32 },
   { fromArticle := 34, fromPara := 1, fromItem := 0, piece := 1, text := "《野生动物保护法》第三十三条", target := .article 33 },
   { fromArticle := 35, fromPara := 1, fromItem := 0, piece := 1, text := "《野生动物保护法》第三十四条", target := .article 34 },
   { fromArticle := 37, fromPara := 1, fromItem := 0, piece := 1, text := "《野生动物保护法》第三十七条", target := .article 37 },
   { fromArticle := 37, fromPara := 1, fromItem := 0, piece := 3, text := "《野生动物保护法》第三十七条", target := .article 37 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff80818185567186018562ddd6a70690_found : unresolved LeanLawCn.History.Law.H_npc_ysdw2009.skeleton then_D_ff80818185567186018562ddd6a70690 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff80818185567186018562ddd6a70690_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40e1456008e8.articles then_D_ff80818185567186018562ddd6a70690 = true := by decide +kernel

/-- 第32条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff80818185567186018562ddd6a70690_a32_changed : changedText LeanLawCn.History.Law.H_npc_ysdw2009.articles LeanLawCn.Corpus.Law.D_ff80818185567186018562ddd6a70690.articles 32 = true := by decide +kernel

/-- 第33条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff80818185567186018562ddd6a70690_a33_changed : changedText LeanLawCn.History.Law.H_npc_ysdw2009.articles LeanLawCn.Corpus.Law.D_ff80818185567186018562ddd6a70690.articles 33 = true := by decide +kernel

/-- 第34条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff80818185567186018562ddd6a70690_a34_changed : changedText LeanLawCn.History.Law.H_npc_ysdw2009.articles LeanLawCn.Corpus.Law.D_ff80818185567186018562ddd6a70690.articles 34 = true := by decide +kernel

/-- 第37条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff80818185567186018562ddd6a70690_a37_changed : changedText LeanLawCn.History.Law.H_npc_ysdw2009.articles LeanLawCn.Corpus.Law.D_ff80818185567186018562ddd6a70690.articles 37 = true := by decide +kernel

end LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f40e1456008e8
