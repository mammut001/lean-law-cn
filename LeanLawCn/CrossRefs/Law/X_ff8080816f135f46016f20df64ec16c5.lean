-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f20df64ec16c5
import LeanLawCn.Corpus.Law.D_ff8081817ab22b8a017abd777cdc05d8

namespace LeanLawCn.CrossRefs.Law.X_ff8080816f135f46016f20df64ec16c5

/-! # 中华人民共和国高等教育法：引用其他法律

按目标计一共 1 处。1 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国教育法》（`LeanLawCn.Corpus.Law.D_ff8081817ab22b8a017abd777cdc05d8`，2021-04-30 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081817ab22b8a017abd777cdc05d8 : List Ref :=
  [{ fromArticle := 60, fromPara := 2, fromItem := 0, piece := 1, text := "第五十六条", target := .article 56 }]

/-- 《中华人民共和国教育法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081817ab22b8a017abd777cdc05d8_found : unresolved LeanLawCn.Corpus.Law.D_ff8081817ab22b8a017abd777cdc05d8.skeleton to_D_ff8081817ab22b8a017abd777cdc05d8 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081817ab22b8a017abd777cdc05d8_quoted : allQuoted LeanLawCn.Corpus.Law.D_ff8080816f135f46016f20df64ec16c5.articles to_D_ff8081817ab22b8a017abd777cdc05d8 = true := by decide +kernel

end LeanLawCn.CrossRefs.Law.X_ff8080816f135f46016f20df64ec16c5
