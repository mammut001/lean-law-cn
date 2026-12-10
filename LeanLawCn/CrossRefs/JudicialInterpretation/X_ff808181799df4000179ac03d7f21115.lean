-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179ac03d7f21115
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7c4060811

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df4000179ac03d7f21115

/-! # 最高人民法院关于适用《中华人民共和国保险法》若干问题的解释（三）：引用其他法律

按目标计一共 11 处。11 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国保险法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7c4060811`，2015-04-24 施行的现行文本）11 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf7c4060811 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第三十四条", target := .article 34 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第三十四条第一款", target := .para 34 1 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第三十三条第二款", target := .para 33 2 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 3, text := "第三十四条第三款", target := .para 34 3 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第三十六条", target := .article 36 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第四十二条", target := .article 42 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第四十二条第二款", target := .para 42 2 },
   { fromArticle := 16, fromPara := 2, fromItem := 0, piece := 1, text := "第四十三条", target := .article 43 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第四十五条", target := .article 45 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "第四十五条", target := .article 45 },
   { fromArticle := 23, fromPara := 2, fromItem := 0, piece := 1, text := "第四十五条", target := .article 45 }]

/-- 《中华人民共和国保险法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf7c4060811_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7c4060811.skeleton to_D_2c909fdd678bf17901678bf7c4060811 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf7c4060811_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179ac03d7f21115.articles to_D_2c909fdd678bf17901678bf7c4060811 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df4000179ac03d7f21115
