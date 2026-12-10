-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179b19faeb22f06
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf8688a0a5f

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df6140179b19faeb22f06

/-! # 最高人民法院关于审理涉及公证活动相关民事案件的若干规定：引用其他法律

按目标计一共 3 处。3 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国公证法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf8688a0a5f`，2018-01-01 施行的现行文本）3 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf8688a0a5f : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第四十三条", target := .article 43 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第三十九条", target := .article 39 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第四十条", target := .article 40 }]

/-- 《中华人民共和国公证法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf8688a0a5f_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf8688a0a5f.skeleton to_D_2c909fdd678bf17901678bf8688a0a5f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf8688a0a5f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179b19faeb22f06.articles to_D_2c909fdd678bf17901678bf8688a0a5f = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df6140179b19faeb22f06
