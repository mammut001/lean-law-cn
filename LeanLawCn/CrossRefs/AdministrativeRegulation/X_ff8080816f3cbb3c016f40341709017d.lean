-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40341709017d
import LeanLawCn.Corpus.Law.D_ff8081817918fa9601792049b58802de

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f40341709017d

/-! # 中华人民共和国渔港水域交通安全管理条例：引用其他法律

按目标计一共 1 处。1 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国海上交通安全法》（`LeanLawCn.Corpus.Law.D_ff8081817918fa9601792049b58802de`，2021-09-01 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081817918fa9601792049b58802de : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国海上交通安全法》第四十八条", target := .article 48 }]

/-- 《中华人民共和国海上交通安全法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081817918fa9601792049b58802de_found : unresolved LeanLawCn.Corpus.Law.D_ff8081817918fa9601792049b58802de.skeleton to_D_ff8081817918fa9601792049b58802de = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081817918fa9601792049b58802de_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40341709017d.articles to_D_ff8081817918fa9601792049b58802de = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f40341709017d
