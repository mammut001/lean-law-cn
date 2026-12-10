-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff808181844232f7018576e428bd60b5
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf5c87c0145
import LeanLawCn.Corpus.Law.D_ff808181865edc140186d9d6f1cb2503

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff808181844232f7018576e428bd60b5

/-! # 缔结条约管理办法：引用其他法律

按目标计一共 2 处。2 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国立法法》（`LeanLawCn.Corpus.Law.D_ff808181865edc140186d9d6f1cb2503`，2023-03-15 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808181865edc140186d9d6f1cb2503 : List Ref :=
  [{ fromArticle := 16, fromPara := 1, fromItem := 6, piece := 1, text := "第八条", target := .article 8 }]

/-- 《中华人民共和国立法法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181865edc140186d9d6f1cb2503_found : unresolved LeanLawCn.Corpus.Law.D_ff808181865edc140186d9d6f1cb2503.skeleton to_D_ff808181865edc140186d9d6f1cb2503 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181865edc140186d9d6f1cb2503_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff808181844232f7018576e428bd60b5.articles to_D_ff808181865edc140186d9d6f1cb2503 = true := by decide +kernel

/-- 引用《中华人民共和国缔结条约程序法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf5c87c0145`，1990-12-28 施行的现行文本）1 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf5c87c0145 : List Ref :=
  [{ fromArticle := 32, fromPara := 1, fromItem := 0, piece := 1, text := "第十四条", target := .article 14 }]

/-- 《中华人民共和国缔结条约程序法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf5c87c0145_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf5c87c0145.skeleton to_D_2c909fdd678bf17901678bf5c87c0145 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf5c87c0145_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff808181844232f7018576e428bd60b5.articles to_D_2c909fdd678bf17901678bf5c87c0145 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff808181844232f7018576e428bd60b5
