-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f415bd1da233f
import LeanLawCn.Corpus.Law.D_ff8081818d6a463901905f1d7ca72d2d
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf8a5c90b63

namespace LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f415bd1da233f

/-! # 中华人民共和国国境卫生检疫法实施细则：引用的法律后来修订过，对照当时的版本

本文件 2019-03-02 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国国境卫生检疫法》2 处。本文件公布时施行的是2018-04-27 公布、2018-04-27 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf8a5c90b63`）。 -/
def then_D_ff8081818d6a463901905f1d7ca72d2d : List Ref :=
  [{ fromArticle := 104, fromPara := 1, fromItem := 0, piece := 1, text := "《国境卫生检疫法》第十八条", target := .article 18 },
   { fromArticle := 104, fromPara := 1, fromItem := 0, piece := 3, text := "第十九条", target := .article 19 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081818d6a463901905f1d7ca72d2d_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf8a5c90b63.skeleton then_D_ff8081818d6a463901905f1d7ca72d2d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081818d6a463901905f1d7ca72d2d_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f415bd1da233f.articles then_D_ff8081818d6a463901905f1d7ca72d2d = true := by decide +kernel

/-- 第18条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818d6a463901905f1d7ca72d2d_a18_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf8a5c90b63.articles LeanLawCn.Corpus.Law.D_ff8081818d6a463901905f1d7ca72d2d.articles 18 = true := by decide +kernel

/-- 第19条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818d6a463901905f1d7ca72d2d_a19_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf8a5c90b63.articles LeanLawCn.Corpus.Law.D_ff8081818d6a463901905f1d7ca72d2d.articles 19 = true := by decide +kernel

end LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f415bd1da233f
