-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff808181927f12760196429801fb66cf
import LeanLawCn.CivilCode.Skeleton

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff808181927f12760196429801fb66cf

/-! # 婚姻登记条例：引用其他法律

按目标计一共 2 处。2 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）2 处，都找得到。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零五十二条", target := .article 1052 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 3, text := "第一千零五十三条", target := .article 1053 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff808181927f12760196429801fb66cf.articles to_CivilCode = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff808181927f12760196429801fb66cf
