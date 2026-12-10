-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4133f0051cdd
import LeanLawCn.Corpus.Law.D_ff80818187aa32f90187bd2e440b052a
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf78309075d

namespace LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f4133f0051cdd

/-! # 中华人民共和国反间谍法实施细则：引用的法律后来修订过，对照当时的版本

本文件 2017-11-22 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国反间谍法》9 处。本文件公布时施行的是2014-11-01 公布、2014-11-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf78309075d`）。 -/
def then_D_ff80818187aa32f90187bd2e440b052a : List Ref :=
  [{ fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "《反间谍法》第三十九条", target := .article 39 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "《反间谍法》第八条", target := .article 8 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "《反间谍法》第七条", target := .article 7 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 0, text := "《反间谍法》第二十四条", target := .article 24 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 0, text := "《反间谍法》第二十五条", target := .article 25 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "《反间谍法》第二十七条", target := .article 27 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "《反间谍法》第二十九条", target := .article 29 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "《反间谍法》第三十条", target := .article 30 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "《反间谍法》第三十条", target := .article 30 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff80818187aa32f90187bd2e440b052a_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf78309075d.skeleton then_D_ff80818187aa32f90187bd2e440b052a = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff80818187aa32f90187bd2e440b052a_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4133f0051cdd.articles then_D_ff80818187aa32f90187bd2e440b052a = true := by decide +kernel

/-- 第39条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff80818187aa32f90187bd2e440b052a_a39_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf78309075d.articles LeanLawCn.Corpus.Law.D_ff80818187aa32f90187bd2e440b052a.articles 39 = true := by decide +kernel

/-- 第8条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff80818187aa32f90187bd2e440b052a_a8_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf78309075d.articles LeanLawCn.Corpus.Law.D_ff80818187aa32f90187bd2e440b052a.articles 8 = true := by decide +kernel

/-- 第7条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff80818187aa32f90187bd2e440b052a_a7_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf78309075d.articles LeanLawCn.Corpus.Law.D_ff80818187aa32f90187bd2e440b052a.articles 7 = true := by decide +kernel

/-- 第24条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff80818187aa32f90187bd2e440b052a_a24_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf78309075d.articles LeanLawCn.Corpus.Law.D_ff80818187aa32f90187bd2e440b052a.articles 24 = true := by decide +kernel

/-- 第25条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff80818187aa32f90187bd2e440b052a_a25_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf78309075d.articles LeanLawCn.Corpus.Law.D_ff80818187aa32f90187bd2e440b052a.articles 25 = true := by decide +kernel

/-- 第27条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff80818187aa32f90187bd2e440b052a_a27_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf78309075d.articles LeanLawCn.Corpus.Law.D_ff80818187aa32f90187bd2e440b052a.articles 27 = true := by decide +kernel

/-- 第29条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff80818187aa32f90187bd2e440b052a_a29_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf78309075d.articles LeanLawCn.Corpus.Law.D_ff80818187aa32f90187bd2e440b052a.articles 29 = true := by decide +kernel

/-- 第30条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff80818187aa32f90187bd2e440b052a_a30_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf78309075d.articles LeanLawCn.Corpus.Law.D_ff80818187aa32f90187bd2e440b052a.articles 30 = true := by decide +kernel

end LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f4133f0051cdd
