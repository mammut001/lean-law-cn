-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f41085bb51282
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f215dc4071a64
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf717e705eb

namespace LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f41085bb51282

/-! # 中华人民共和国车船税法实施条例：引用的法律后来修订过，对照当时的版本

本文件 2019-03-02 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国车船税法》5 处。本文件公布时施行的是2011-02-25 公布、2012-01-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf717e705eb`）。 -/
def then_D_ff8080816f135f46016f215dc4071a64 : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第一条", target := .article 1 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第三条第一项", target := .itemOfArticle 3 1 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第三条第二项", target := .itemOfArticle 3 2 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第三条第三项", target := .itemOfArticle 3 3 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "第八条", target := .article 8 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8080816f135f46016f215dc4071a64_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf717e705eb.skeleton then_D_ff8080816f135f46016f215dc4071a64 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8080816f135f46016f215dc4071a64_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f41085bb51282.articles then_D_ff8080816f135f46016f215dc4071a64 = true := by decide +kernel

/-- 第1条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff8080816f135f46016f215dc4071a64_a1_same : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf717e705eb.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f215dc4071a64.articles 1 1 = true := by decide +kernel

/-- 第3条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8080816f135f46016f215dc4071a64_a3_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf717e705eb.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f215dc4071a64.articles 3 = true := by decide +kernel

/-- 第8条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff8080816f135f46016f215dc4071a64_a8_same : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf717e705eb.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f215dc4071a64.articles 8 8 = true := by decide +kernel

end LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f41085bb51282
