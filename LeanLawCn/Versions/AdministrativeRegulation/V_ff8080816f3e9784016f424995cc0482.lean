-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e9784016f424995cc0482
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_xingfa20060629

namespace LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3e9784016f424995cc0482

/-! # 乳品质量安全监督管理条例：引用的法律后来修订过，对照当时的版本

本文件 2008-10-09 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》2 处。本文件公布时施行的是2006-06-29 公布、2006-06-29 施行的版本（`LeanLawCn.History.Law.H_xingfa20060629`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 54, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十四条", target := .article 144 },
   { fromArticle := 55, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十三条", target := .article 143 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa20060629.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e9784016f424995cc0482.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第144条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a144_changed : changedText LeanLawCn.History.Law.H_xingfa20060629.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 144 = true := by decide +kernel

/-- 第143条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a143_changed : changedText LeanLawCn.History.Law.H_xingfa20060629.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 143 = true := by decide +kernel

end LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3e9784016f424995cc0482
