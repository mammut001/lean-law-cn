-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f403671de018d
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f216bf96b1ae6
import LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f403671de018d

/-! # 期货交易管理条例：引用其他法律

按目标计一共 2 处。2 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国公司法》（`LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07`，2024-07-01 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818c9108eb018cb6922f750c07 : List Ref :=
  [{ fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国公司法》第一百四十六条", target := .article 146 }]

/-- 《中华人民共和国公司法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818c9108eb018cb6922f750c07_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07.skeleton to_D_ff8081818c9108eb018cb6922f750c07 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818c9108eb018cb6922f750c07_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f403671de018d.articles to_D_ff8081818c9108eb018cb6922f750c07 = true := by decide +kernel

/-- 引用《中华人民共和国行政许可法》（`LeanLawCn.Corpus.Law.D_ff8080816f135f46016f216bf96b1ae6`，2019-04-23 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8080816f135f46016f216bf96b1ae6 : List Ref :=
  [{ fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国行政许可法》第七十条", target := .article 70 }]

/-- 《中华人民共和国行政许可法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f135f46016f216bf96b1ae6_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f135f46016f216bf96b1ae6.skeleton to_D_ff8080816f135f46016f216bf96b1ae6 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f135f46016f216bf96b1ae6_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f403671de018d.articles to_D_ff8080816f135f46016f216bf96b1ae6 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f403671de018d
