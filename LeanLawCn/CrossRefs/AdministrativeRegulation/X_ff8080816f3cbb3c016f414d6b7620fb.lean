-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f414d6b7620fb
import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f410a7d6612f4
import LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e5543627f52

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f414d6b7620fb

/-! # 森林采伐更新管理办法：引用其他法律

按目标计一共 4 处。4 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国森林法实施条例》（`LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f410a7d6612f4`，2018-03-19 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8080816f3cbb3c016f410a7d6612f4 : List Ref :=
  [{ fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第三十条", target := .article 30 }]

/-- 《中华人民共和国森林法实施条例》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f3cbb3c016f410a7d6612f4_found : unresolved LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f410a7d6612f4.skeleton to_D_ff8080816f3cbb3c016f410a7d6612f4 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f3cbb3c016f410a7d6612f4_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f414d6b7620fb.articles to_D_ff8080816f3cbb3c016f410a7d6612f4 = true := by decide +kernel

/-- 引用《中华人民共和国森林法》（`LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e5543627f52`，2020-07-01 施行的现行文本）3 处，都找得到。其中 3 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff80808171e9e18101727e5543627f52 : List Ref :=
  [{ fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "第三十九条", target := .article 39 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "第三十九条", target := .article 39 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 5, text := "第四十五条", target := .article 45 }]

/-- 《中华人民共和国森林法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff80808171e9e18101727e5543627f52_found : unresolved LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e5543627f52.skeleton to_D_ff80808171e9e18101727e5543627f52 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff80808171e9e18101727e5543627f52_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f414d6b7620fb.articles to_D_ff80808171e9e18101727e5543627f52 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f414d6b7620fb
