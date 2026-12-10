-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff808181a22bc96801a23adac50c36c1
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1cf499ff11eb

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff808181a22bc96801a23adac50c36c1

/-! # 中华人民共和国计量法实施细则：引用其他法律

按目标计一共 1 处。1 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国计量法》（`LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1cf499ff11eb`，2018-10-26 施行的现行文本）1 处，都找得到。 -/
def to_D_ff8080816f135f46016f1cf499ff11eb : List Ref :=
  [{ fromArticle := 41, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国计量法》第十四条", target := .article 14 }]

/-- 《中华人民共和国计量法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f135f46016f1cf499ff11eb_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1cf499ff11eb.skeleton to_D_ff8080816f135f46016f1cf499ff11eb = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f135f46016f1cf499ff11eb_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff808181a22bc96801a23adac50c36c1.articles to_D_ff8080816f135f46016f1cf499ff11eb = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff808181a22bc96801a23adac50c36c1
