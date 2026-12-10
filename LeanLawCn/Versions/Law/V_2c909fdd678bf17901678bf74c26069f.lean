-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b
import LeanLawCn.History.Law.H_npc_xss1996
import LeanLawCn.History.Law.H_xingfa20110501

namespace LeanLawCn.Versions.Law.V_2c909fdd678bf17901678bf74c26069f

/-! # 中华人民共和国国家赔偿法：引用的法律后来修订过，对照当时的版本

本文件 2012-10-26 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》2 处。本文件公布时施行的是2011-02-25 公布、2011-05-01 施行的版本（`LeanLawCn.History.Law.H_xingfa20110501`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 19, fromPara := 1, fromItem := 2, piece := 1, text := "第十七条", target := .article 17 },
   { fromArticle := 19, fromPara := 1, fromItem := 2, piece := 3, text := "第十八条", target := .article 18 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa20110501.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第17条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a17_changed : changedText LeanLawCn.History.Law.H_xingfa20110501.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 17 = true := by decide +kernel

/-- 第18条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a18_same : sameText LeanLawCn.History.Law.H_xingfa20110501.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 18 18 = true := by decide +kernel

/-- 引用《中华人民共和国刑事诉讼法》1 处。本文件公布时施行的是1996-03-17 公布、1997-01-01 施行的版本（`LeanLawCn.History.Law.H_npc_xss1996`）。 -/
def then_D_ff8080816f135f46016f1d1b81b01351_vnpc_xss1996 : List Ref :=
  [{ fromArticle := 19, fromPara := 1, fromItem := 3, piece := 1, text := "第十五条", target := .article 15 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8080816f135f46016f1d1b81b01351_vnpc_xss1996_found : unresolved LeanLawCn.History.Law.H_npc_xss1996.skeleton then_D_ff8080816f135f46016f1d1b81b01351_vnpc_xss1996 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8080816f135f46016f1d1b81b01351_vnpc_xss1996_quoted : allQuoted LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f.articles then_D_ff8080816f135f46016f1d1b81b01351_vnpc_xss1996 = true := by decide +kernel

/-- 第15条：当时的全文，一字不差就是现行版本的第16条。 -/
theorem D_ff8080816f135f46016f1d1b81b01351_vnpc_xss1996_a15_moved_a16 : sameText LeanLawCn.History.Law.H_npc_xss1996.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.articles 15 16 = true := by decide +kernel

/-- 第15条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8080816f135f46016f1d1b81b01351_vnpc_xss1996_a15_changed : changedText LeanLawCn.History.Law.H_npc_xss1996.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.articles 15 = true := by decide +kernel

/-- 引用《中华人民共和国刑事诉讼法》3 处。本文件公布时施行的是2012-03-14 公布、2013-01-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b`）。 -/
def then_D_ff8080816f135f46016f1d1b81b01351_v2c909fdd678bf17901678bf73b09063b : List Ref :=
  [{ fromArticle := 19, fromPara := 1, fromItem := 3, piece := 3, text := "第一百七十三条第二款", target := .para 173 2 },
   { fromArticle := 19, fromPara := 1, fromItem := 3, piece := 5, text := "第二百七十三条第二款", target := .para 273 2 },
   { fromArticle := 19, fromPara := 1, fromItem := 3, piece := 7, text := "第二百七十九条", target := .article 279 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8080816f135f46016f1d1b81b01351_v2c909fdd678bf17901678bf73b09063b_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b.skeleton then_D_ff8080816f135f46016f1d1b81b01351_v2c909fdd678bf17901678bf73b09063b = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8080816f135f46016f1d1b81b01351_v2c909fdd678bf17901678bf73b09063b_quoted : allQuoted LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f.articles then_D_ff8080816f135f46016f1d1b81b01351_v2c909fdd678bf17901678bf73b09063b = true := by decide +kernel

/-- 第173条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8080816f135f46016f1d1b81b01351_v2c909fdd678bf17901678bf73b09063b_a173_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.articles 173 = true := by decide +kernel

/-- 第273条：当时的全文，一字不差就是现行版本的第284条。 -/
theorem D_ff8080816f135f46016f1d1b81b01351_v2c909fdd678bf17901678bf73b09063b_a273_moved_a284 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.articles 273 284 = true := by decide +kernel

/-- 第273条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8080816f135f46016f1d1b81b01351_v2c909fdd678bf17901678bf73b09063b_a273_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.articles 273 = true := by decide +kernel

/-- 第279条：当时的全文，一字不差就是现行版本的第290条。 -/
theorem D_ff8080816f135f46016f1d1b81b01351_v2c909fdd678bf17901678bf73b09063b_a279_moved_a290 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.articles 279 290 = true := by decide +kernel

/-- 第279条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8080816f135f46016f1d1b81b01351_v2c909fdd678bf17901678bf73b09063b_a279_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.articles 279 = true := by decide +kernel

end LeanLawCn.Versions.Law.V_2c909fdd678bf17901678bf74c26069f
