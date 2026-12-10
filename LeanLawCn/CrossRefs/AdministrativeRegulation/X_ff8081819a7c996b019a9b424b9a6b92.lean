-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081819a7c996b019a9b424b9a6b92
import LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4c797ed15ff

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8081819a7c996b019a9b424b9a6b92

/-! # 对外使用国徽图案的办法：引用其他法律

按目标计一共 1 处。1 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国国徽法》（`LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4c797ed15ff`，2021-01-01 施行的现行文本）1 处，都找得到。 -/
def to_D_ff808081752b7d430175e4c797ed15ff : List Ref :=
  [{ fromArticle := 3, fromPara := 2, fromItem := 0, piece := 1, text := "第八条第二项", target := .itemOfArticle 8 2 }]

/-- 《中华人民共和国国徽法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808081752b7d430175e4c797ed15ff_found : unresolved LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4c797ed15ff.skeleton to_D_ff808081752b7d430175e4c797ed15ff = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808081752b7d430175e4c797ed15ff_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081819a7c996b019a9b424b9a6b92.articles to_D_ff808081752b7d430175e4c797ed15ff = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8081819a7c996b019a9b424b9a6b92
