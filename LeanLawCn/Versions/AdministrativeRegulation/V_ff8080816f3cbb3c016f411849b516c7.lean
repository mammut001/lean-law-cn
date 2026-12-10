-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f411849b516c7
import LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf70bc70587

namespace LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f411849b516c7

/-! # 著作权集体管理条例：引用的法律后来修订过，对照当时的版本

本文件 2013-12-07 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国著作权法》8 处。本文件公布时施行的是2010-02-26 公布、2010-04-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf70bc70587`）。 -/
def then_D_ff808081752b7d430175e4766bab1557 : List Ref :=
  [{ fromArticle := 25, fromPara := 1, fromItem := 0, piece := 1, text := "第二十三条", target := .article 23 },
   { fromArticle := 25, fromPara := 1, fromItem := 0, piece := 3, text := "第三十三条第二款", target := .para 33 2 },
   { fromArticle := 25, fromPara := 1, fromItem := 0, piece := 5, text := "第四十条第三款", target := .para 40 3 },
   { fromArticle := 25, fromPara := 1, fromItem := 0, piece := 7, text := "第四十三条第二款", target := .para 43 2 },
   { fromArticle := 25, fromPara := 1, fromItem := 0, piece := 9, text := "第四十四条", target := .article 44 },
   { fromArticle := 47, fromPara := 1, fromItem := 0, piece := 1, text := "第二十三条", target := .article 23 },
   { fromArticle := 47, fromPara := 1, fromItem := 0, piece := 3, text := "第三十三条第二款", target := .para 33 2 },
   { fromArticle := 47, fromPara := 1, fromItem := 0, piece := 5, text := "第四十条第三款", target := .para 40 3 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808081752b7d430175e4766bab1557_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf70bc70587.skeleton then_D_ff808081752b7d430175e4766bab1557 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808081752b7d430175e4766bab1557_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f411849b516c7.articles then_D_ff808081752b7d430175e4766bab1557 = true := by decide +kernel

/-- 第23条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808081752b7d430175e4766bab1557_a23_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf70bc70587.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557.articles 23 = true := by decide +kernel

/-- 第33条：当时的全文，一字不差就是现行版本的第35条。 -/
theorem D_ff808081752b7d430175e4766bab1557_a33_moved_a35 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf70bc70587.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557.articles 33 35 = true := by decide +kernel

/-- 第33条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808081752b7d430175e4766bab1557_a33_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf70bc70587.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557.articles 33 = true := by decide +kernel

/-- 第40条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808081752b7d430175e4766bab1557_a40_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf70bc70587.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557.articles 40 = true := by decide +kernel

/-- 第43条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808081752b7d430175e4766bab1557_a43_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf70bc70587.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557.articles 43 = true := by decide +kernel

/-- 第44条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808081752b7d430175e4766bab1557_a44_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf70bc70587.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557.articles 44 = true := by decide +kernel

end LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f411849b516c7
