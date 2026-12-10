-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f413251961c66
import LeanLawCn.Corpus.Law.D_ff808181927b2d1a019289f0860a0405
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf673070401

namespace LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f413251961c66

/-! # 中华人民共和国统计法实施条例：引用的法律后来修订过，对照当时的版本

本文件 2017-05-28 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国统计法》10 处。本文件公布时施行的是2009-06-27 公布、2010-01-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf673070401`）。 -/
def then_D_ff808181927b2d1a019289f0860a0405 : List Ref :=
  [{ fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第十七条第二款", target := .para 17 2 },
   { fromArticle := 29, fromPara := 1, fromItem := 0, piece := 1, text := "第二十五条", target := .article 25 },
   { fromArticle := 40, fromPara := 1, fromItem := 0, piece := 1, text := "第三十七条第四项", target := .itemOfArticle 37 4 },
   { fromArticle := 49, fromPara := 1, fromItem := 0, piece := 1, text := "第三十八条第一款", target := .para 38 1 },
   { fromArticle := 49, fromPara := 1, fromItem := 0, piece := 3, text := "第三十九条第一款", target := .para 39 1 },
   { fromArticle := 49, fromPara := 1, fromItem := 0, piece := 5, text := "第三十八条", target := .article 38 },
   { fromArticle := 49, fromPara := 1, fromItem := 0, piece := 7, text := "第三十九条", target := .article 39 },
   { fromArticle := 50, fromPara := 1, fromItem := 0, piece := 1, text := "第四十一条第二款", target := .para 41 2 },
   { fromArticle := 50, fromPara := 1, fromItem := 4, piece := 1, text := "第四十一条第一款", target := .para 41 1 },
   { fromArticle := 53, fromPara := 1, fromItem := 0, piece := 1, text := "第三十五条", target := .article 35 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181927b2d1a019289f0860a0405_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf673070401.skeleton then_D_ff808181927b2d1a019289f0860a0405 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181927b2d1a019289f0860a0405_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f413251961c66.articles then_D_ff808181927b2d1a019289f0860a0405 = true := by decide +kernel

/-- 第17条：当时的全文，一字不差就是现行版本的第19条。 -/
theorem D_ff808181927b2d1a019289f0860a0405_a17_moved_a19 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf673070401.articles LeanLawCn.Corpus.Law.D_ff808181927b2d1a019289f0860a0405.articles 17 19 = true := by decide +kernel

/-- 第17条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181927b2d1a019289f0860a0405_a17_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf673070401.articles LeanLawCn.Corpus.Law.D_ff808181927b2d1a019289f0860a0405.articles 17 = true := by decide +kernel

/-- 第25条：当时的全文，一字不差就是现行版本的第28条。 -/
theorem D_ff808181927b2d1a019289f0860a0405_a25_moved_a28 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf673070401.articles LeanLawCn.Corpus.Law.D_ff808181927b2d1a019289f0860a0405.articles 25 28 = true := by decide +kernel

/-- 第25条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181927b2d1a019289f0860a0405_a25_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf673070401.articles LeanLawCn.Corpus.Law.D_ff808181927b2d1a019289f0860a0405.articles 25 = true := by decide +kernel

/-- 第37条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181927b2d1a019289f0860a0405_a37_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf673070401.articles LeanLawCn.Corpus.Law.D_ff808181927b2d1a019289f0860a0405.articles 37 = true := by decide +kernel

/-- 第38条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181927b2d1a019289f0860a0405_a38_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf673070401.articles LeanLawCn.Corpus.Law.D_ff808181927b2d1a019289f0860a0405.articles 38 = true := by decide +kernel

/-- 第39条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181927b2d1a019289f0860a0405_a39_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf673070401.articles LeanLawCn.Corpus.Law.D_ff808181927b2d1a019289f0860a0405.articles 39 = true := by decide +kernel

/-- 第41条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181927b2d1a019289f0860a0405_a41_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf673070401.articles LeanLawCn.Corpus.Law.D_ff808181927b2d1a019289f0860a0405.articles 41 = true := by decide +kernel

/-- 第35条：当时的全文，一字不差就是现行版本的第38条。 -/
theorem D_ff808181927b2d1a019289f0860a0405_a35_moved_a38 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf673070401.articles LeanLawCn.Corpus.Law.D_ff808181927b2d1a019289f0860a0405.articles 35 38 = true := by decide +kernel

/-- 第35条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181927b2d1a019289f0860a0405_a35_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf673070401.articles LeanLawCn.Corpus.Law.D_ff808181927b2d1a019289f0860a0405.articles 35 = true := by decide +kernel

end LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f413251961c66
