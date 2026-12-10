-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc0d6e2e0453
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7c4060811

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffc0d6e2e0453

/-! # 最高人民法院关于适用《中华人民共和国保险法》若干问题的解释（一）：引用其他法律

按目标计一共 7 处。7 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国保险法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7c4060811`，2015-04-24 施行的现行文本）7 处，都找得到。其中 7 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_2c909fdd678bf17901678bf7c4060811 : List Ref :=
  [{ fromArticle := 5, fromPara := 1, fromItem := 1, piece := 1, text := "第二十三条", target := .article 23 },
   { fromArticle := 5, fromPara := 1, fromItem := 2, piece := 1, text := "第十六条", target := .article 16 },
   { fromArticle := 5, fromPara := 1, fromItem := 2, piece := 3, text := "第三十二条", target := .article 32 },
   { fromArticle := 5, fromPara := 1, fromItem := 2, piece := 5, text := "第十六条", target := .article 16 },
   { fromArticle := 5, fromPara := 1, fromItem := 3, piece := 1, text := "第十六条第二款", target := .para 16 2 },
   { fromArticle := 5, fromPara := 1, fromItem := 3, piece := 3, text := "第十六条", target := .article 16 },
   { fromArticle := 5, fromPara := 1, fromItem := 4, piece := 1, text := "第四十九条", target := .article 49 }]

/-- 《中华人民共和国保险法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf7c4060811_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7c4060811.skeleton to_D_2c909fdd678bf17901678bf7c4060811 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf7c4060811_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc0d6e2e0453.articles to_D_2c909fdd678bf17901678bf7c4060811 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffc0d6e2e0453
