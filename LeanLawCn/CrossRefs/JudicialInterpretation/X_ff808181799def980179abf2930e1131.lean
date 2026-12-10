-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179abf2930e1131
import LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799def980179abf2930e1131

/-! # 最高人民法院关于审理无正本提单交付货物案件适用法律若干问题的规定：引用其他法律

按目标计一共 3 处。3 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国海商法》（`LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c`，2026-05-01 施行的现行文本）3 处，都找得到。其中 3 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_1349e6aadd4947fe83ff811739825d3c : List Ref :=
  [{ fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第五十六条", target := .article 56 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第二百五十七条", target := .article 257 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第二百六十七条", target := .article 267 }]

/-- 《中华人民共和国海商法》现行文本里，这些目标都找得到。 -/
theorem to_D_1349e6aadd4947fe83ff811739825d3c_found : unresolved LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c.skeleton to_D_1349e6aadd4947fe83ff811739825d3c = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_1349e6aadd4947fe83ff811739825d3c_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179abf2930e1131.articles to_D_1349e6aadd4947fe83ff811739825d3c = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799def980179abf2930e1131
