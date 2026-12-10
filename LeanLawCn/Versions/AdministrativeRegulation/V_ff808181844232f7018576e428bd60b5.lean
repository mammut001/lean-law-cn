-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff808181844232f7018576e428bd60b5
import LeanLawCn.Corpus.Law.D_ff808181865edc140186d9d6f1cb2503
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf783fc0767

namespace LeanLawCn.Versions.AdministrativeRegulation.V_ff808181844232f7018576e428bd60b5

/-! # 缔结条约管理办法：引用的法律后来修订过，对照当时的版本

本文件 2022-10-16 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国立法法》1 处。本文件公布时施行的是2015-03-15 公布、2015-03-15 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf783fc0767`）。 -/
def then_D_ff808181865edc140186d9d6f1cb2503 : List Ref :=
  [{ fromArticle := 16, fromPara := 1, fromItem := 6, piece := 1, text := "第八条", target := .article 8 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181865edc140186d9d6f1cb2503_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf783fc0767.skeleton then_D_ff808181865edc140186d9d6f1cb2503 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181865edc140186d9d6f1cb2503_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff808181844232f7018576e428bd60b5.articles then_D_ff808181865edc140186d9d6f1cb2503 = true := by decide +kernel

/-- 第8条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181865edc140186d9d6f1cb2503_a8_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf783fc0767.articles LeanLawCn.Corpus.Law.D_ff808181865edc140186d9d6f1cb2503.articles 8 = true := by decide +kernel

end LeanLawCn.Versions.AdministrativeRegulation.V_ff808181844232f7018576e428bd60b5
