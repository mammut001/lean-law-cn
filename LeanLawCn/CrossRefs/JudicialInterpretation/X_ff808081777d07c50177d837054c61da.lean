-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d07c50177d837054c61da
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7670606ef
import LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808081777d07c50177d837054c61da

/-! # 最高人民法院关于审理食品安全民事纠纷案件适用法律若干问题的解释（一）：引用其他法律

按目标计一共 16 处。16 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国食品安全法》（`LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3`，2025-12-01 施行的现行文本）15 处，都找得到。其中 15 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_7b5a76d0461745a08d3f964916b87ef3 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条第一款", target := .para 148 1 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条", target := .article 148 },
   { fromArticle := 2, fromPara := 2, fromItem := 0, piece := 1, text := "第一百四十八条", target := .article 148 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第六十二条", target := .article 62 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 3, text := "第一百三十一条", target := .article 131 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条", target := .article 148 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十三条第一款", target := .para 123 1 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 3, text := "第一百二十三条第二款", target := .para 123 2 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条", target := .article 148 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条第二款", target := .para 148 2 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条", target := .article 148 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条", target := .article 148 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条第二款", target := .para 148 2 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条第二款", target := .para 148 2 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条", target := .article 148 }]

/-- 《中华人民共和国食品安全法》现行文本里，这些目标都找得到。 -/
theorem to_D_7b5a76d0461745a08d3f964916b87ef3_found : unresolved LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.skeleton to_D_7b5a76d0461745a08d3f964916b87ef3 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_7b5a76d0461745a08d3f964916b87ef3_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d07c50177d837054c61da.articles to_D_7b5a76d0461745a08d3f964916b87ef3 = true := by decide +kernel

/-- 引用《中华人民共和国消费者权益保护法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7670606ef`，2014-03-15 施行的现行文本）1 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf7670606ef : List Ref :=
  [{ fromArticle := 7, fromPara := 1, fromItem := 0, piece := 3, text := "第五十五条第一款", target := .para 55 1 }]

/-- 《中华人民共和国消费者权益保护法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf7670606ef_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7670606ef.skeleton to_D_2c909fdd678bf17901678bf7670606ef = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf7670606ef_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d07c50177d837054c61da.articles to_D_2c909fdd678bf17901678bf7670606ef = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808081777d07c50177d837054c61da
