-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7c4060811
import LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf76abb070d

namespace LeanLawCn.Versions.Law.V_2c909fdd678bf17901678bf7c4060811

/-! # 中华人民共和国保险法：引用的法律后来修订过，对照当时的版本

本文件 2015-04-24 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国公司法》1 处。本文件公布时施行的是2013-12-28 公布、2014-03-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf76abb070d`）。 -/
def then_D_ff8081818c9108eb018cb6922f750c07 : List Ref :=
  [{ fromArticle := 82, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国公司法》第一百四十六条", target := .article 146 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081818c9108eb018cb6922f750c07_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf76abb070d.skeleton then_D_ff8081818c9108eb018cb6922f750c07 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081818c9108eb018cb6922f750c07_quoted : allQuoted LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7c4060811.articles then_D_ff8081818c9108eb018cb6922f750c07 = true := by decide +kernel

/-- 第146条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818c9108eb018cb6922f750c07_a146_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf76abb070d.articles LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07.articles 146 = true := by decide +kernel

end LeanLawCn.Versions.Law.V_2c909fdd678bf17901678bf7c4060811
