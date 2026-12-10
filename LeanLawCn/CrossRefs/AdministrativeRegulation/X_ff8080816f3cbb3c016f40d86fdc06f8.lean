-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40d86fdc06f8
import LeanLawCn.Corpus.Law.D_7ee5a369049e412bbd1a96a2fef74abb

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f40d86fdc06f8

/-! # 中华人民共和国民用航空器权利登记条例：引用其他法律

按目标计一共 2 处。2 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民用航空法》（`LeanLawCn.Corpus.Law.D_7ee5a369049e412bbd1a96a2fef74abb`，2026-07-01 施行的现行文本）2 处，都找不到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_7ee5a369049e412bbd1a96a2fef74abb_missing : List Ref :=
  [{ fromArticle := 6, fromPara := 1, fromItem := 3, piece := 1, text := "《中华人民共和国民用航空法》第十一条第(二)项或者第(三)项", target := .itemOfArticle 11 2 },
   { fromArticle := 6, fromPara := 1, fromItem := 3, piece := 1, text := "《中华人民共和国民用航空法》第十一条第(二)项或者第(三)项", target := .itemOfArticle 11 3 }]

/-- 《中华人民共和国民用航空法》现行文本里，这些目标都找不到。 -/
theorem to_D_7ee5a369049e412bbd1a96a2fef74abb_missing_none : noneResolve LeanLawCn.Corpus.Law.D_7ee5a369049e412bbd1a96a2fef74abb.skeleton to_D_7ee5a369049e412bbd1a96a2fef74abb_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_7ee5a369049e412bbd1a96a2fef74abb_missing_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40d86fdc06f8.articles to_D_7ee5a369049e412bbd1a96a2fef74abb_missing = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f40d86fdc06f8
