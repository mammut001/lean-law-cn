-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f410a7d6612f4
import LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e5543627f52
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf67afe0429

namespace LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f410a7d6612f4

/-! # 中华人民共和国森林法实施条例：引用的法律后来修订过，对照当时的版本

本文件 2018-03-19 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国森林法》2 处。本文件公布时施行的是2009-08-27 公布、2009-08-27 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf67afe0429`）。 -/
def then_D_ff80808171e9e18101727e5543627f52 : List Ref :=
  [{ fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第八条第一款第(五)项", target := .item 8 1 5 },
   { fromArticle := 41, fromPara := 2, fromItem := 0, piece := 1, text := "第四十四条", target := .article 44 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff80808171e9e18101727e5543627f52_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf67afe0429.skeleton then_D_ff80808171e9e18101727e5543627f52 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff80808171e9e18101727e5543627f52_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f410a7d6612f4.articles then_D_ff80808171e9e18101727e5543627f52 = true := by decide +kernel

/-- 第8条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff80808171e9e18101727e5543627f52_a8_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf67afe0429.articles LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e5543627f52.articles 8 = true := by decide +kernel

/-- 第44条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff80808171e9e18101727e5543627f52_a44_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf67afe0429.articles LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e5543627f52.articles 44 = true := by decide +kernel

end LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f410a7d6612f4
