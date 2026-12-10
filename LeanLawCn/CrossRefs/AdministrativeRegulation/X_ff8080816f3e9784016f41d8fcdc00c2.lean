-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e9784016f41d8fcdc00c2
import LeanLawCn.Corpus.Law.D_ff808181927b083b01930c94de976c66

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3e9784016f41d8fcdc00c2

/-! # 长城保护条例：引用其他法律

按目标计一共 4 处。4 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国文物保护法》（`LeanLawCn.Corpus.Law.D_ff808181927b083b01930c94de976c66`，2025-03-01 施行的现行文本）4 处，都找得到。其中 4 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808181927b083b01930c94de976c66 : List Ref :=
  [{ fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第十七条", target := .article 17 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 3, text := "第十八条", target := .article 18 },
   { fromArticle := 25, fromPara := 1, fromItem := 0, piece := 1, text := "第六十六条", target := .article 66 },
   { fromArticle := 29, fromPara := 1, fromItem := 0, piece := 1, text := "第七十六条", target := .article 76 }]

/-- 《中华人民共和国文物保护法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181927b083b01930c94de976c66_found : unresolved LeanLawCn.Corpus.Law.D_ff808181927b083b01930c94de976c66.skeleton to_D_ff808181927b083b01930c94de976c66 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181927b083b01930c94de976c66_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e9784016f41d8fcdc00c2.articles to_D_ff808181927b083b01930c94de976c66 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3e9784016f41d8fcdc00c2
