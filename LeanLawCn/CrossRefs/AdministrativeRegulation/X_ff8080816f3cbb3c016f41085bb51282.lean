-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f41085bb51282
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f215dc4071a64

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f41085bb51282

/-! # 中华人民共和国车船税法实施条例：引用其他法律

按目标计一共 5 处。5 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国车船税法》（`LeanLawCn.Corpus.Law.D_ff8080816f135f46016f215dc4071a64`，2019-04-23 施行的现行文本）5 处，都找得到。其中 5 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8080816f135f46016f215dc4071a64 : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第一条", target := .article 1 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第三条第一项", target := .itemOfArticle 3 1 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第三条第二项", target := .itemOfArticle 3 2 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第三条第三项", target := .itemOfArticle 3 3 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "第八条", target := .article 8 }]

/-- 《中华人民共和国车船税法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f135f46016f215dc4071a64_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f135f46016f215dc4071a64.skeleton to_D_ff8080816f135f46016f215dc4071a64 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f135f46016f215dc4071a64_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f41085bb51282.articles to_D_ff8080816f135f46016f215dc4071a64 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f41085bb51282
