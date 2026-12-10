-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbc248e20019
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffbc248e20019

/-! # 最高人民法院关于审理毒品犯罪案件适用法律若干问题的解释：引用其他法律

按目标计一共 28 处。28 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国刑法》（`LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92`，2021-03-01 施行的现行文本）28 处，都找得到。其中 28 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十七条第二款第一项", target := .item 347 2 1 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 3, text := "第三百四十八条", target := .article 348 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十七条第三款", target := .para 347 3 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 3, text := "第三百四十八条", target := .article 348 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十七条第二款第三项", target := .item 347 2 3 },
   { fromArticle := 3, fromPara := 2, fromItem := 0, piece := 1, text := "第三百四十七条第二款第四项", target := .item 347 2 4 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十七条第四款", target := .para 347 4 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十八条", target := .article 348 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 5, text := "第三百四十八条", target := .article 348 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十九条第一款", target := .para 349 1 },
   { fromArticle := 6, fromPara := 2, fromItem := 0, piece := 1, text := "第三百四十九条第一款", target := .para 349 1 },
   { fromArticle := 6, fromPara := 2, fromItem := 1, piece := 1, text := "第三百四十七条第二款第一项", target := .item 347 2 1 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第三百五十条第一款", target := .para 350 1 },
   { fromArticle := 7, fromPara := 2, fromItem := 0, piece := 3, text := "第三百五十条第一款", target := .para 350 1 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第三百五十条第一款", target := .para 350 1 },
   { fromArticle := 8, fromPara := 2, fromItem := 0, piece := 1, text := "第三百五十条第一款", target := .para 350 1 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第三百五十一条第一款第一项", target := .item 351 1 1 },
   { fromArticle := 9, fromPara := 2, fromItem := 0, piece := 3, text := "第三百五十一条第二款", target := .para 351 2 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第三百五十二条", target := .article 352 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第三百五十三条第一款", target := .para 353 1 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第三百五十四条", target := .article 354 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第三百五十五条第一款", target := .para 355 1 },
   { fromArticle := 13, fromPara := 1, fromItem := 1, piece := 1, text := "第三百四十七条第三款", target := .para 347 3 },
   { fromArticle := 13, fromPara := 2, fromItem := 0, piece := 1, text := "第三百五十五条第一款", target := .para 355 1 },
   { fromArticle := 13, fromPara := 2, fromItem := 1, piece := 1, text := "第三百四十七条第三款", target := .para 347 3 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十七条之一", target := .article ⟨287, 1⟩ },
   { fromArticle := 14, fromPara := 2, fromItem := 0, piece := 1, text := "第二百八十七条之一", target := .article ⟨287, 1⟩ },
   { fromArticle := 14, fromPara := 2, fromItem := 0, piece := 3, text := "第二百八十七条之二", target := .article ⟨287, 2⟩ }]

/-- 《中华人民共和国刑法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.skeleton to_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbc248e20019.articles to_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffbc248e20019
