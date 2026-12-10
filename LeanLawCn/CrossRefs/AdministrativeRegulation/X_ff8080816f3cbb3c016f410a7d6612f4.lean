-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f410a7d6612f4
import LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e5543627f52

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f410a7d6612f4

/-! # 中华人民共和国森林法实施条例：引用其他法律

按目标计一共 2 处。2 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国森林法》（`LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e5543627f52`，2020-07-01 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff80808171e9e18101727e5543627f52 : List Ref :=
  [{ fromArticle := 41, fromPara := 2, fromItem := 0, piece := 1, text := "第四十四条", target := .article 44 }]

/-- 《中华人民共和国森林法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff80808171e9e18101727e5543627f52_found : unresolved LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e5543627f52.skeleton to_D_ff80808171e9e18101727e5543627f52 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff80808171e9e18101727e5543627f52_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f410a7d6612f4.articles to_D_ff80808171e9e18101727e5543627f52 = true := by decide +kernel

/-- 引用《中华人民共和国森林法》（`LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e5543627f52`，2020-07-01 施行的现行文本）1 处，都找不到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff80808171e9e18101727e5543627f52_missing : List Ref :=
  [{ fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第八条第一款第(五)项", target := .item 8 1 5 }]

/-- 《中华人民共和国森林法》现行文本里，这些目标都找不到。 -/
theorem to_D_ff80808171e9e18101727e5543627f52_missing_none : noneResolve LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e5543627f52.skeleton to_D_ff80808171e9e18101727e5543627f52_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff80808171e9e18101727e5543627f52_missing_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f410a7d6612f4.articles to_D_ff80808171e9e18101727e5543627f52_missing = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f410a7d6612f4
