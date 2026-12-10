-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b493019e5e6dc5a950e5
import LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081819e48b493019e5e6dc5a950e5

/-! # 最高人民法院关于适用《中华人民共和国海商法》时间效力的若干规定：引用其他法律

按目标计一共 5 处。5 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国海商法》（`LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c`，2026-05-01 施行的现行文本）5 处，都找得到。其中 5 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_1349e6aadd4947fe83ff811739825d3c : List Ref :=
  [{ fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第十八条", target := .article 18 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第四章第五节", target := .chapterSection 1 4 5 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第二百五十九条", target := .article 259 },
   { fromArticle := 7, fromPara := 2, fromItem := 0, piece := 1, text := "第二百四十八条", target := .article 248 },
   { fromArticle := 7, fromPara := 2, fromItem := 0, piece := 3, text := "第二百六十一条", target := .article 261 }]

/-- 《中华人民共和国海商法》现行文本里，这些目标都找得到。 -/
theorem to_D_1349e6aadd4947fe83ff811739825d3c_found : unresolved LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c.skeleton to_D_1349e6aadd4947fe83ff811739825d3c = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_1349e6aadd4947fe83ff811739825d3c_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b493019e5e6dc5a950e5.articles to_D_1349e6aadd4947fe83ff811739825d3c = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081819e48b493019e5e6dc5a950e5
