-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff808081777d07c50177b8d5366638be
import LeanLawCn.Corpus.Law.D_e29e88f12bc041d48b8b9086c4a4ece7
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf76a110703

namespace LeanLawCn.Versions.AdministrativeRegulation.V_ff808081777d07c50177b8d5366638be

/-! # 中华人民共和国渔业法实施细则：引用的法律后来修订过，对照当时的版本

本文件 2020-11-29 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国渔业法》10 处。本文件公布时施行的是2013-12-28 公布、2013-12-28 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf76a110703`）。 -/
def then_D_e29e88f12bc041d48b8b9086c4a4ece7 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国渔业法》(以下简称《渔业法》)第三十四条", target := .article 34 },
   { fromArticle := 29, fromPara := 1, fromItem := 0, piece := 1, text := "《渔业法》第二十八条", target := .article 28 },
   { fromArticle := 30, fromPara := 1, fromItem := 0, piece := 1, text := "《渔业法》第二十九条", target := .article 29 },
   { fromArticle := 31, fromPara := 1, fromItem := 0, piece := 1, text := "《渔业法》第三十条", target := .article 30 },
   { fromArticle := 32, fromPara := 1, fromItem := 0, piece := 1, text := "《渔业法》第三十一条", target := .article 31 },
   { fromArticle := 34, fromPara := 1, fromItem := 0, piece := 1, text := "《渔业法》第二十八条", target := .article 28 },
   { fromArticle := 34, fromPara := 1, fromItem := 0, piece := 3, text := "第三十条", target := .article 30 },
   { fromArticle := 34, fromPara := 1, fromItem := 0, piece := 5, text := "第三十一条", target := .article 31 },
   { fromArticle := 34, fromPara := 1, fromItem := 0, piece := 7, text := "第三十二条", target := .article 32 },
   { fromArticle := 37, fromPara := 1, fromItem := 0, piece := 1, text := "《渔业法》第八条", target := .article 8 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_e29e88f12bc041d48b8b9086c4a4ece7_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf76a110703.skeleton then_D_e29e88f12bc041d48b8b9086c4a4ece7 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_e29e88f12bc041d48b8b9086c4a4ece7_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff808081777d07c50177b8d5366638be.articles then_D_e29e88f12bc041d48b8b9086c4a4ece7 = true := by decide +kernel

/-- 第34条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_e29e88f12bc041d48b8b9086c4a4ece7_a34_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf76a110703.articles LeanLawCn.Corpus.Law.D_e29e88f12bc041d48b8b9086c4a4ece7.articles 34 = true := by decide +kernel

/-- 第28条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_e29e88f12bc041d48b8b9086c4a4ece7_a28_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf76a110703.articles LeanLawCn.Corpus.Law.D_e29e88f12bc041d48b8b9086c4a4ece7.articles 28 = true := by decide +kernel

/-- 第29条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_e29e88f12bc041d48b8b9086c4a4ece7_a29_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf76a110703.articles LeanLawCn.Corpus.Law.D_e29e88f12bc041d48b8b9086c4a4ece7.articles 29 = true := by decide +kernel

/-- 第30条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_e29e88f12bc041d48b8b9086c4a4ece7_a30_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf76a110703.articles LeanLawCn.Corpus.Law.D_e29e88f12bc041d48b8b9086c4a4ece7.articles 30 = true := by decide +kernel

/-- 第31条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_e29e88f12bc041d48b8b9086c4a4ece7_a31_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf76a110703.articles LeanLawCn.Corpus.Law.D_e29e88f12bc041d48b8b9086c4a4ece7.articles 31 = true := by decide +kernel

/-- 第32条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_e29e88f12bc041d48b8b9086c4a4ece7_a32_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf76a110703.articles LeanLawCn.Corpus.Law.D_e29e88f12bc041d48b8b9086c4a4ece7.articles 32 = true := by decide +kernel

/-- 第8条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_e29e88f12bc041d48b8b9086c4a4ece7_a8_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf76a110703.articles LeanLawCn.Corpus.Law.D_e29e88f12bc041d48b8b9086c4a4ece7.articles 8 = true := by decide +kernel

end LeanLawCn.Versions.AdministrativeRegulation.V_ff808081777d07c50177b8d5366638be
