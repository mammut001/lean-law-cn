-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179ac02b05c115a
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7c4060811
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799def980179ac02b05c115a

/-! # 最高人民法院关于适用《中华人民共和国保险法》若干问题的解释（二）：引用其他法律

按目标计一共 14 处。14 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国保险法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7c4060811`，2015-04-24 施行的现行文本）13 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf7c4060811 : List Ref :=
  [{ fromArticle := 3, fromPara := 2, fromItem := 0, piece := 1, text := "第一百一十六条", target := .article 116 },
   { fromArticle := 3, fromPara := 2, fromItem := 0, piece := 3, text := "第一百三十一条", target := .article 131 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第十六条第一款", target := .para 16 1 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第十六条第二款", target := .para 16 2 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第十六条第四款", target := .para 16 4 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 3, text := "第五款", target := .para 16 5 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第十七条第二款", target := .para 17 2 },
   { fromArticle := 9, fromPara := 2, fromItem := 0, piece := 1, text := "第十七条第二款", target := .para 17 2 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第十七条第二款", target := .para 17 2 },
   { fromArticle := 11, fromPara := 2, fromItem := 0, piece := 1, text := "第十七条第二款", target := .para 17 2 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第二十三条", target := .article 23 },
   { fromArticle := 15, fromPara := 2, fromItem := 0, piece := 1, text := "第二十二条", target := .article 22 },
   { fromArticle := 16, fromPara := 2, fromItem := 0, piece := 1, text := "第六十条第一款", target := .para 60 1 }]

/-- 《中华人民共和国保险法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf7c4060811_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7c4060811.skeleton to_D_2c909fdd678bf17901678bf7c4060811 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf7c4060811_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179ac02b05c115a.articles to_D_2c909fdd678bf17901678bf7c4060811 = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国民事诉讼法》第四十八条", target := .article 48 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179ac02b05c115a.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799def980179ac02b05c115a
