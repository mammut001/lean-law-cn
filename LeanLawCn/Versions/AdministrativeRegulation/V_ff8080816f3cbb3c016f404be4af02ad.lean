-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f404be4af02ad
import LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf70bc70587

namespace LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f404be4af02ad

/-! # 计算机软件保护条例：引用的法律后来修订过，对照当时的版本

本文件 2013-01-30 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国著作权法》3 处。本文件公布时施行的是2010-02-26 公布、2010-04-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf70bc70587`）。 -/
def then_D_ff808081752b7d430175e4766bab1557 : List Ref :=
  [{ fromArticle := 25, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国著作权法》第四十九条", target := .article 49 },
   { fromArticle := 26, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国著作权法》第五十条", target := .article 50 },
   { fromArticle := 27, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国著作权法》第五十一条", target := .article 51 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808081752b7d430175e4766bab1557_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf70bc70587.skeleton then_D_ff808081752b7d430175e4766bab1557 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808081752b7d430175e4766bab1557_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f404be4af02ad.articles then_D_ff808081752b7d430175e4766bab1557 = true := by decide +kernel

/-- 第49条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808081752b7d430175e4766bab1557_a49_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf70bc70587.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557.articles 49 = true := by decide +kernel

/-- 第50条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808081752b7d430175e4766bab1557_a50_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf70bc70587.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557.articles 50 = true := by decide +kernel

/-- 第51条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808081752b7d430175e4766bab1557_a51_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf70bc70587.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557.articles 51 = true := by decide +kernel

end LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f404be4af02ad
