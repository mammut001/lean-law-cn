-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b

namespace LeanLawCn.Versions.Law.V_2c909fdd678bf17901678bf74c26069f

/-! # 中华人民共和国国家赔偿法：引用的法律后来修订过，对照当时的版本

本文件 2012-10-26 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑事诉讼法》4 处。本文件公布时施行的是2012-03-14 公布、2013-01-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b`）。 -/
def then_D_ff8080816f135f46016f1d1b81b01351 : List Ref :=
  [{ fromArticle := 19, fromPara := 1, fromItem := 3, piece := 1, text := "第十五条", target := .article 15 },
   { fromArticle := 19, fromPara := 1, fromItem := 3, piece := 3, text := "第一百七十三条第二款", target := .para 173 2 },
   { fromArticle := 19, fromPara := 1, fromItem := 3, piece := 5, text := "第二百七十三条第二款", target := .para 273 2 },
   { fromArticle := 19, fromPara := 1, fromItem := 3, piece := 7, text := "第二百七十九条", target := .article 279 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8080816f135f46016f1d1b81b01351_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b.skeleton then_D_ff8080816f135f46016f1d1b81b01351 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8080816f135f46016f1d1b81b01351_quoted : allQuoted LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f.articles then_D_ff8080816f135f46016f1d1b81b01351 = true := by decide +kernel

/-- 第15条：当时的全文，一字不差就是现行版本的第16条。 -/
theorem D_ff8080816f135f46016f1d1b81b01351_a15_moved_a16 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.articles 15 16 = true := by decide +kernel

/-- 第15条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8080816f135f46016f1d1b81b01351_a15_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.articles 15 = true := by decide +kernel

/-- 第173条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8080816f135f46016f1d1b81b01351_a173_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.articles 173 = true := by decide +kernel

/-- 第273条：当时的全文，一字不差就是现行版本的第284条。 -/
theorem D_ff8080816f135f46016f1d1b81b01351_a273_moved_a284 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.articles 273 284 = true := by decide +kernel

/-- 第273条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8080816f135f46016f1d1b81b01351_a273_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.articles 273 = true := by decide +kernel

/-- 第279条：当时的全文，一字不差就是现行版本的第290条。 -/
theorem D_ff8080816f135f46016f1d1b81b01351_a279_moved_a290 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.articles 279 290 = true := by decide +kernel

/-- 第279条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8080816f135f46016f1d1b81b01351_a279_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.articles 279 = true := by decide +kernel

end LeanLawCn.Versions.Law.V_2c909fdd678bf17901678bf74c26069f
