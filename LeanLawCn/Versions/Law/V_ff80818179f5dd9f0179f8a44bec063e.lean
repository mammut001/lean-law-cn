-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.Law.D_ff80818179f5dd9f0179f8a44bec063e
import LeanLawCn.Corpus.Law.D_ff80818197af9ccc0197b159c38a0408
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7478e0695

namespace LeanLawCn.Versions.Law.V_ff80818179f5dd9f0179f8a44bec063e

/-! # 中华人民共和国军事设施保护法：引用的法律后来修订过，对照当时的版本

本文件 2021-06-10 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国治安管理处罚法》3 处。本文件公布时施行的是2012-10-26 公布、2013-01-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7478e0695`）。 -/
def then_D_ff80818197af9ccc0197b159c38a0408 : List Ref :=
  [{ fromArticle := 60, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国治安管理处罚法》第二十三条", target := .article 23 },
   { fromArticle := 61, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国治安管理处罚法》第二十八条", target := .article 28 },
   { fromArticle := 62, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国治安管理处罚法》第三十三条", target := .article 33 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff80818197af9ccc0197b159c38a0408_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7478e0695.skeleton then_D_ff80818197af9ccc0197b159c38a0408 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff80818197af9ccc0197b159c38a0408_quoted : allQuoted LeanLawCn.Corpus.Law.D_ff80818179f5dd9f0179f8a44bec063e.articles then_D_ff80818197af9ccc0197b159c38a0408 = true := by decide +kernel

/-- 第23条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff80818197af9ccc0197b159c38a0408_a23_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7478e0695.articles LeanLawCn.Corpus.Law.D_ff80818197af9ccc0197b159c38a0408.articles 23 = true := by decide +kernel

/-- 第28条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff80818197af9ccc0197b159c38a0408_a28_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7478e0695.articles LeanLawCn.Corpus.Law.D_ff80818197af9ccc0197b159c38a0408.articles 28 = true := by decide +kernel

/-- 第33条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff80818197af9ccc0197b159c38a0408_a33_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7478e0695.articles LeanLawCn.Corpus.Law.D_ff80818197af9ccc0197b159c38a0408.articles 33 = true := by decide +kernel

end LeanLawCn.Versions.Law.V_ff80818179f5dd9f0179f8a44bec063e
