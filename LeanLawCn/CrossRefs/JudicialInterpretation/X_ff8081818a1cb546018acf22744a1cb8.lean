-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818a1cb546018acf22744a1cb8
import LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e5543627f52
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081818a1cb546018acf22744a1cb8

/-! # 最高人民法院关于审理破坏森林资源刑事案件适用法律若干问题的解释：引用其他法律

按目标计一共 24 处。24 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国刑法》（`LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92`，2021-03-01 施行的现行文本）22 处，都找得到。 -/
def to_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十二条", target := .article 342 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 3, text := "第三百四十二条", target := .article 342 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十四条", target := .article 344 },
   { fromArticle := 2, fromPara := 2, fromItem := 0, piece := 3, text := "第三百四十四条", target := .article 344 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十五条第一款", target := .para 345 1 },
   { fromArticle := 3, fromPara := 2, fromItem := 0, piece := 1, text := "第二百七十五条", target := .article 275 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十五条第一款", target := .para 345 1 },
   { fromArticle := 4, fromPara := 2, fromItem := 0, piece := 3, text := "第三百四十五条第一款", target := .para 345 1 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十五条第二款", target := .para 345 2 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十五条第二款", target := .para 345 2 },
   { fromArticle := 6, fromPara := 2, fromItem := 0, piece := 3, text := "第三百四十五条第二款", target := .para 345 2 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十五条第三款", target := .para 345 3 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十五条第三款", target := .para 345 3 },
   { fromArticle := 8, fromPara := 2, fromItem := 0, piece := 3, text := "第三百四十五条第三款", target := .para 345 3 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十条第一款", target := .para 280 1 },
   { fromArticle := 10, fromPara := 2, fromItem := 0, piece := 1, text := "第二百二十五条", target := .article 225 },
   { fromArticle := 10, fromPara := 2, fromItem := 0, piece := 3, text := "第二百八十条", target := .article 280 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第二百六十四条", target := .article 264 },
   { fromArticle := 11, fromPara := 2, fromItem := 0, piece := 1, text := "第二百六十四条", target := .article 264 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十二条", target := .article 342 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 3, text := "第三百四十四条", target := .article 344 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 5, text := "第三百四十五条", target := .article 345 }]

/-- 《中华人民共和国刑法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.skeleton to_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818a1cb546018acf22744a1cb8.articles to_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 引用《中华人民共和国森林法》（`LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e5543627f52`，2020-07-01 施行的现行文本）2 处，都找得到。 -/
def to_D_ff80808171e9e18101727e5543627f52 : List Ref :=
  [{ fromArticle := 3, fromPara := 1, fromItem := 2, piece := 1, text := "第五十六条第三款", target := .para 56 3 },
   { fromArticle := 5, fromPara := 1, fromItem := 2, piece := 1, text := "第五十六条第三款", target := .para 56 3 }]

/-- 《中华人民共和国森林法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff80808171e9e18101727e5543627f52_found : unresolved LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e5543627f52.skeleton to_D_ff80808171e9e18101727e5543627f52 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff80808171e9e18101727e5543627f52_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818a1cb546018acf22744a1cb8.articles to_D_ff80808171e9e18101727e5543627f52 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081818a1cb546018acf22744a1cb8
