-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54a6401a0cd82ab826446
import LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf60a1b023f

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081819ff54a6401a0cd82ab826446

/-! # 最高人民法院关于审理船舶油污损害赔偿纠纷案件若干问题的规定：引用其他法律

按目标计一共 4 处。4 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国海商法》（`LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c`，2026-05-01 施行的现行文本）3 处，都找得到。 -/
def to_D_1349e6aadd4947fe83ff811739825d3c : List Ref :=
  [{ fromArticle := 19, fromPara := 2, fromItem := 0, piece := 3, text := "第二百零七条", target := .article 207 },
   { fromArticle := 19, fromPara := 2, fromItem := 0, piece := 5, text := "第十一章", target := .chapter 1 11 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "第十一章", target := .chapter 1 11 }]

/-- 《中华人民共和国海商法》现行文本里，这些目标都找得到。 -/
theorem to_D_1349e6aadd4947fe83ff811739825d3c_found : unresolved LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c.skeleton to_D_1349e6aadd4947fe83ff811739825d3c = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_1349e6aadd4947fe83ff811739825d3c_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54a6401a0cd82ab826446.articles to_D_1349e6aadd4947fe83ff811739825d3c = true := by decide +kernel

/-- 引用《中华人民共和国海事诉讼特别程序法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf60a1b023f`，2000-07-01 施行的现行文本）1 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf60a1b023f : List Ref :=
  [{ fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第一百零六条第一款", target := .para 106 1 }]

/-- 《中华人民共和国海事诉讼特别程序法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf60a1b023f_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf60a1b023f.skeleton to_D_2c909fdd678bf17901678bf60a1b023f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf60a1b023f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54a6401a0cd82ab826446.articles to_D_2c909fdd678bf17901678bf60a1b023f = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081819ff54a6401a0cd82ab826446
