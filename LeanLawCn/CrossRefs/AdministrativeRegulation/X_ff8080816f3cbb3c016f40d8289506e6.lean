-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40d8289506e6
import LeanLawCn.Corpus.Law.D_ff808181927b083b01930c94de976c66

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f40d8289506e6

/-! # 中华人民共和国文物保护法实施条例：引用其他法律

按目标计一共 7 处。7 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国文物保护法》（`LeanLawCn.Corpus.Law.D_ff808181927b083b01930c94de976c66`，2025-03-01 施行的现行文本）5 处，都找得到。其中 5 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808181927b083b01930c94de976c66 : List Ref :=
  [{ fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第十二条", target := .article 12 },
   { fromArticle := 24, fromPara := 1, fromItem := 0, piece := 1, text := "第三十条第一款", target := .para 30 1 },
   { fromArticle := 31, fromPara := 1, fromItem := 0, piece := 1, text := "第三十六条", target := .article 36 },
   { fromArticle := 62, fromPara := 1, fromItem := 0, piece := 1, text := "第六十六条", target := .article 66 },
   { fromArticle := 62, fromPara := 1, fromItem := 0, piece := 3, text := "第七十三条", target := .article 73 }]

/-- 《中华人民共和国文物保护法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181927b083b01930c94de976c66_found : unresolved LeanLawCn.Corpus.Law.D_ff808181927b083b01930c94de976c66.skeleton to_D_ff808181927b083b01930c94de976c66 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181927b083b01930c94de976c66_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40d8289506e6.articles to_D_ff808181927b083b01930c94de976c66 = true := by decide +kernel

/-- 引用《中华人民共和国文物保护法》（`LeanLawCn.Corpus.Law.D_ff808181927b083b01930c94de976c66`，2025-03-01 施行的现行文本）2 处，都找不到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808181927b083b01930c94de976c66_missing : List Ref :=
  [{ fromArticle := 24, fromPara := 2, fromItem := 0, piece := 1, text := "第三十条第二款", target := .para 30 2 },
   { fromArticle := 57, fromPara := 1, fromItem := 0, piece := 1, text := "第六十六条第二款", target := .para 66 2 }]

/-- 《中华人民共和国文物保护法》现行文本里，这些目标都找不到。 -/
theorem to_D_ff808181927b083b01930c94de976c66_missing_none : noneResolve LeanLawCn.Corpus.Law.D_ff808181927b083b01930c94de976c66.skeleton to_D_ff808181927b083b01930c94de976c66_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181927b083b01930c94de976c66_missing_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40d8289506e6.articles to_D_ff808181927b083b01930c94de976c66_missing = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f40d8289506e6
