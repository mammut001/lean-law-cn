-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f414d6b7620fb
import LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e5543627f52
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf67afe0429

namespace LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f414d6b7620fb

/-! # 森林采伐更新管理办法：引用的法律后来修订过，对照当时的版本

本文件 2011-01-08 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国森林法》3 处。本文件公布时施行的是2009-08-27 公布、2009-08-27 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf67afe0429`）。 -/
def then_D_ff80808171e9e18101727e5543627f52 : List Ref :=
  [{ fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "第三十九条", target := .article 39 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "第三十九条", target := .article 39 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 5, text := "第四十五条", target := .article 45 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff80808171e9e18101727e5543627f52_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf67afe0429.skeleton then_D_ff80808171e9e18101727e5543627f52 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff80808171e9e18101727e5543627f52_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f414d6b7620fb.articles then_D_ff80808171e9e18101727e5543627f52 = true := by decide +kernel

/-- 第39条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff80808171e9e18101727e5543627f52_a39_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf67afe0429.articles LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e5543627f52.articles 39 = true := by decide +kernel

/-- 第45条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff80808171e9e18101727e5543627f52_a45_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf67afe0429.articles LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e5543627f52.articles 45 = true := by decide +kernel

end LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f414d6b7620fb
