-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40da9a270766
import LeanLawCn.Corpus.Law.D_ff8081819667441b019686946a752bbd
import LeanLawCn.History.Law.H_npc_crb1989

namespace LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f40da9a270766

/-! # 中华人民共和国传染病防治法实施办法：引用的法律后来修订过，对照当时的版本

本文件 1991-12-06 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国传染病防治法》6 处。本文件公布时施行的是1989-02-21 公布、1989-09-01 施行的版本（`LeanLawCn.History.Law.H_npc_crb1989`）。 -/
def then_D_ff8081819667441b019686946a752bbd : List Ref :=
  [{ fromArticle := 3, fromPara := 2, fromItem := 0, piece := 1, text := "《传染病防治法》第三十二条第一款", target := .para 32 1 },
   { fromArticle := 53, fromPara := 1, fromItem := 0, piece := 1, text := "《传染病防治法》第二十五条", target := .article 25 },
   { fromArticle := 53, fromPara := 1, fromItem := 0, piece := 3, text := "《传染病防治法》第二十五条第一款", target := .para 25 1 },
   { fromArticle := 54, fromPara := 1, fromItem := 0, piece := 1, text := "《传染病防治法》第二十五条", target := .article 25 },
   { fromArticle := 55, fromPara := 4, fromItem := 0, piece := 3, text := "《传染病防治法》第二十八条第三款", target := .para 28 3 },
   { fromArticle := 73, fromPara := 6, fromItem := 0, piece := 1, text := "《传染病防治法》第二十五条", target := .article 25 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081819667441b019686946a752bbd_found : unresolved LeanLawCn.History.Law.H_npc_crb1989.skeleton then_D_ff8081819667441b019686946a752bbd = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081819667441b019686946a752bbd_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40da9a270766.articles then_D_ff8081819667441b019686946a752bbd = true := by decide +kernel

/-- 第32条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081819667441b019686946a752bbd_a32_changed : changedText LeanLawCn.History.Law.H_npc_crb1989.articles LeanLawCn.Corpus.Law.D_ff8081819667441b019686946a752bbd.articles 32 = true := by decide +kernel

/-- 第25条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081819667441b019686946a752bbd_a25_changed : changedText LeanLawCn.History.Law.H_npc_crb1989.articles LeanLawCn.Corpus.Law.D_ff8081819667441b019686946a752bbd.articles 25 = true := by decide +kernel

/-- 第28条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081819667441b019686946a752bbd_a28_changed : changedText LeanLawCn.History.Law.H_npc_crb1989.articles LeanLawCn.Corpus.Law.D_ff8081819667441b019686946a752bbd.articles 28 = true := by decide +kernel

end LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f40da9a270766
