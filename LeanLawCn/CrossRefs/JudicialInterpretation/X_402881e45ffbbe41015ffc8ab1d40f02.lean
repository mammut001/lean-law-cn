-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc8ab1d40f02
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffc8ab1d40f02

/-! # 最高人民法院关于审理非法出版物刑事案件具体应用法律若干问题的解释：引用其他法律

按目标计一共 21 处。21 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国刑法》（`LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92`，2021-03-01 施行的现行文本）21 处，都找得到。其中 21 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一百零三条第二款", target := .para 103 2 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 3, text := "第一百零五条第二款", target := .para 105 2 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第二百一十七条", target := .article 217 },
   { fromArticle := 2, fromPara := 1, fromItem := 1, piece := 1, text := "第二百一十七条", target := .article 217 },
   { fromArticle := 2, fromPara := 2, fromItem := 0, piece := 1, text := "第二百一十七条", target := .article 217 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第二百一十七条第（一）项", target := .itemOfArticle 217 1 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第二百一十八条", target := .article 218 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 3, text := "第二百一十八条", target := .article 218 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第二百一十七条", target := .article 217 },
   { fromArticle := 5, fromPara := 2, fromItem := 0, piece := 1, text := "第二百一十七条", target := .article 217 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第二百四十六条", target := .article 246 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第二百五十条", target := .article 250 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第三百六十三条第一款", target := .para 363 1 },
   { fromArticle := 8, fromPara := 2, fromItem := 0, piece := 1, text := "第三百六十三条第一款", target := .para 363 1 },
   { fromArticle := 8, fromPara := 3, fromItem := 0, piece := 1, text := "第三百六十三条第一款", target := .para 363 1 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第三百六十三条第二款", target := .para 363 2 },
   { fromArticle := 9, fromPara := 3, fromItem := 0, piece := 1, text := "第三百六十三条第一款", target := .para 363 1 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第三百六十四条第一款", target := .para 364 1 },
   { fromArticle := 10, fromPara := 2, fromItem := 0, piece := 1, text := "第三百六十四条第二款", target := .para 364 2 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 3, text := "第二百二十五条第（三）项", target := .itemOfArticle 225 3 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十五条第（三）项", target := .itemOfArticle 225 3 }]

/-- 《中华人民共和国刑法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.skeleton to_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc8ab1d40f02.articles to_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffc8ab1d40f02
