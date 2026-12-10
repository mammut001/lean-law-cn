-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179ac050b09116a
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7c4060811

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799def980179ac050b09116a

/-! # 最高人民法院关于适用《中华人民共和国保险法》若干问题的解释（四）：引用其他法律

按目标计一共 10 处。10 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国保险法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7c4060811`，2015-04-24 施行的现行文本）10 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf7c4060811 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第四十八条", target := .article 48 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 3, text := "第四十九条", target := .article 49 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第四十九条", target := .article 49 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 3, text := "第五十二条", target := .article 52 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第五十七条", target := .article 57 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第六十条", target := .article 60 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第六十三条", target := .article 63 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第六十五条第二款", target := .para 65 2 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第六十五条第二款", target := .para 65 2 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "第六十五条第二款", target := .para 65 2 }]

/-- 《中华人民共和国保险法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf7c4060811_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7c4060811.skeleton to_D_2c909fdd678bf17901678bf7c4060811 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf7c4060811_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179ac050b09116a.articles to_D_2c909fdd678bf17901678bf7c4060811 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799def980179ac050b09116a
