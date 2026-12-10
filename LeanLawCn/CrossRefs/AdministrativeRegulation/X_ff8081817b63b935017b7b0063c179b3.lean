-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081817b63b935017b7b0063c179b3
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f20fe96881756

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8081817b63b935017b7b0063c179b3

/-! # 中华人民共和国民办教育促进法实施条例：引用其他法律

按目标计一共 3 处。3 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民办教育促进法》（`LeanLawCn.Corpus.Law.D_ff8080816f135f46016f20fe96881756`，2018-12-29 施行的现行文本）3 处，都找得到。 -/
def to_D_ff8080816f135f46016f20fe96881756 : List Ref :=
  [{ fromArticle := 63, fromPara := 1, fromItem := 0, piece := 1, text := "第六十二条", target := .article 62 },
   { fromArticle := 64, fromPara := 1, fromItem := 0, piece := 1, text := "第六十二条", target := .article 62 },
   { fromArticle := 65, fromPara := 1, fromItem := 0, piece := 1, text := "第六十四条", target := .article 64 }]

/-- 《中华人民共和国民办教育促进法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f135f46016f20fe96881756_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f135f46016f20fe96881756.skeleton to_D_ff8080816f135f46016f20fe96881756 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f135f46016f20fe96881756_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081817b63b935017b7b0063c179b3.articles to_D_ff8080816f135f46016f20fe96881756 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8081817b63b935017b7b0063c179b3
