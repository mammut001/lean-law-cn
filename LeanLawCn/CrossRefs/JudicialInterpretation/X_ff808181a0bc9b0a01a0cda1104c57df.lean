-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0cda1104c57df
import LeanLawCn.Corpus.Law.D_96630961659b4d87a65b7b1c595097fa

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181a0bc9b0a01a0cda1104c57df

/-! # 最高人民法院关于审理生态环境损害赔偿案件的若干规定（试行）：引用其他法律

按目标计一共 1 处。1 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国生态环境法典》（`LeanLawCn.Corpus.Law.D_96630961659b4d87a65b7b1c595097fa`，2026-08-15 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_96630961659b4d87a65b7b1c595097fa : List Ref :=
  [{ fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零八十一条", target := .article 1081 }]

/-- 《中华人民共和国生态环境法典》现行文本里，这些目标都找得到。 -/
theorem to_D_96630961659b4d87a65b7b1c595097fa_found : unresolved LeanLawCn.Corpus.Law.D_96630961659b4d87a65b7b1c595097fa.skeleton to_D_96630961659b4d87a65b7b1c595097fa = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_96630961659b4d87a65b7b1c595097fa_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0cda1104c57df.articles to_D_96630961659b4d87a65b7b1c595097fa = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181a0bc9b0a01a0cda1104c57df
