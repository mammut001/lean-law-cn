-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808081713927d10171c3d3ff501ccf
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d44e17e1415
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808081713927d10171c3d3ff501ccf

/-! # 人民检察院刑事诉讼规则：引用其他法律

按目标计一共 69 处。68 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

没写成定理的：没认出法律名或条号 1 处。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国刑事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351`，2018-10-26 施行的现行文本）66 处，都找得到。 -/
def to_D_ff8080816f135f46016f1d1b81b01351 : List Ref :=
  [{ fromArticle := 24, fromPara := 1, fromItem := 0, piece := 1, text := "第二十九条", target := .article 29 },
   { fromArticle := 24, fromPara := 1, fromItem := 0, piece := 3, text := "第三十条", target := .article 30 },
   { fromArticle := 27, fromPara := 1, fromItem := 0, piece := 1, text := "第三十条", target := .article 30 },
   { fromArticle := 28, fromPara := 1, fromItem := 0, piece := 1, text := "第二十九条", target := .article 29 },
   { fromArticle := 28, fromPara := 1, fromItem := 0, piece := 3, text := "第三十条", target := .article 30 },
   { fromArticle := 40, fromPara := 1, fromItem := 0, piece := 1, text := "第三十五条", target := .article 35 },
   { fromArticle := 40, fromPara := 2, fromItem := 0, piece := 1, text := "第三十五条", target := .article 35 },
   { fromArticle := 52, fromPara := 1, fromItem := 0, piece := 1, text := "第四十三条第一款", target := .para 43 1 },
   { fromArticle := 55, fromPara := 4, fromItem := 0, piece := 1, text := "第一百零八条第三项、第六项", target := .itemOfArticle 108 3 },
   { fromArticle := 55, fromPara := 4, fromItem := 0, piece := 1, text := "第一百零八条第三项、第六项", target := .itemOfArticle 108 6 },
   { fromArticle := 55, fromPara := 5, fromItem := 0, piece := 1, text := "第三十三条", target := .article 33 },
   { fromArticle := 78, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十八条", target := .article 228 },
   { fromArticle := 90, fromPara := 1, fromItem := 0, piece := 1, text := "第六十九条", target := .article 69 },
   { fromArticle := 91, fromPara := 1, fromItem := 1, piece := 1, text := "第七十一条", target := .article 71 },
   { fromArticle := 91, fromPara := 1, fromItem := 2, piece := 1, text := "第七十一条", target := .article 71 },
   { fromArticle := 94, fromPara := 1, fromItem := 0, piece := 1, text := "第七十一条", target := .article 71 },
   { fromArticle := 99, fromPara := 1, fromItem := 0, piece := 1, text := "第七十条", target := .article 70 },
   { fromArticle := 100, fromPara := 1, fromItem := 0, piece := 1, text := "第七十一条", target := .article 71 },
   { fromArticle := 100, fromPara := 2, fromItem := 0, piece := 1, text := "第七十一条", target := .article 71 },
   { fromArticle := 103, fromPara := 1, fromItem := 0, piece := 1, text := "第七十一条", target := .article 71 },
   { fromArticle := 106, fromPara := 1, fromItem := 0, piece := 1, text := "第七十一条", target := .article 71 },
   { fromArticle := 108, fromPara := 1, fromItem := 0, piece := 1, text := "第七十七条", target := .article 77 },
   { fromArticle := 134, fromPara := 1, fromItem := 0, piece := 1, text := "第八十一条第三款", target := .para 81 3 },
   { fromArticle := 134, fromPara := 1, fromItem := 0, piece := 3, text := "第四款", target := .para 81 4 },
   { fromArticle := 139, fromPara := 1, fromItem := 2, piece := 1, text := "第十六条", target := .article 16 },
   { fromArticle := 141, fromPara := 1, fromItem := 0, piece := 1, text := "第七十四条第一款", target := .para 74 1 },
   { fromArticle := 171, fromPara := 3, fromItem := 1, piece := 1, text := "第十六条", target := .article 16 },
   { fromArticle := 181, fromPara := 1, fromItem := 0, piece := 1, text := "第二编第二章", target := .chapter 2 2 },
   { fromArticle := 242, fromPara := 1, fromItem := 1, piece := 1, text := "第十六条", target := .article 16 },
   { fromArticle := 259, fromPara := 2, fromItem := 0, piece := 1, text := "第一百二十四条", target := .article 124 },
   { fromArticle := 278, fromPara := 1, fromItem := 0, piece := 1, text := "第一百七十七条第二款", target := .para 177 2 },
   { fromArticle := 278, fromPara := 1, fromItem := 1, piece := 1, text := "第十六条", target := .article 16 },
   { fromArticle := 278, fromPara := 1, fromItem := 1, piece := 3, text := "第一百七十七条第一款", target := .para 177 1 },
   { fromArticle := 285, fromPara := 3, fromItem := 0, piece := 1, text := "第十六条", target := .article 16 },
   { fromArticle := 287, fromPara := 1, fromItem := 0, piece := 1, text := "第十六条", target := .article 16 },
   { fromArticle := 306, fromPara := 1, fromItem := 0, piece := 1, text := "第一百五十八条", target := .article 158 },
   { fromArticle := 311, fromPara := 1, fromItem := 1, piece := 1, text := "第一百五十六条", target := .article 156 },
   { fromArticle := 350, fromPara := 1, fromItem := 0, piece := 1, text := "第一百七十五条第二款", target := .para 175 2 },
   { fromArticle := 365, fromPara := 1, fromItem := 0, piece := 1, text := "第十六条", target := .article 16 },
   { fromArticle := 369, fromPara := 1, fromItem := 0, piece := 1, text := "第一百七十五条第四款", target := .para 175 4 },
   { fromArticle := 377, fromPara := 1, fromItem := 0, piece := 1, text := "第一百七十七条第二款", target := .para 177 2 },
   { fromArticle := 385, fromPara := 1, fromItem := 0, piece := 1, text := "第一百七十七条第二款", target := .para 177 2 },
   { fromArticle := 391, fromPara := 2, fromItem := 0, piece := 1, text := "第一百七十二条第二款", target := .para 172 2 },
   { fromArticle := 407, fromPara := 1, fromItem := 0, piece := 1, text := "第一百五十四条", target := .article 154 },
   { fromArticle := 410, fromPara := 2, fromItem := 0, piece := 1, text := "第五十六条", target := .article 56 },
   { fromArticle := 431, fromPara := 2, fromItem := 0, piece := 1, text := "第二百一十五条", target := .article 215 },
   { fromArticle := 467, fromPara := 1, fromItem := 0, piece := 1, text := "第一百七十三条", target := .article 173 },
   { fromArticle := 469, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十二条第一款", target := .para 282 1 },
   { fromArticle := 472, fromPara := 1, fromItem := 0, piece := 3, text := "第一百八十条", target := .article 180 },
   { fromArticle := 492, fromPara := 4, fromItem := 0, piece := 1, text := "第二百八十八条第一款", target := .para 288 1 },
   { fromArticle := 517, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十九条第三款", target := .para 299 3 },
   { fromArticle := 517, fromPara := 2, fromItem := 0, piece := 1, text := "第二百九十九条第二款", target := .para 299 2 },
   { fromArticle := 517, fromPara := 2, fromItem := 0, piece := 3, text := "第三百条第二款", target := .para 300 2 },
   { fromArticle := 522, fromPara := 1, fromItem := 2, piece := 1, text := "第二百九十八条第一款", target := .para 298 1 },
   { fromArticle := 523, fromPara := 2, fromItem := 0, piece := 1, text := "第二百九十八条第一款", target := .para 298 1 },
   { fromArticle := 527, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十八条第一款", target := .para 298 1 },
   { fromArticle := 527, fromPara := 3, fromItem := 0, piece := 1, text := "第二百九十八条第一款", target := .para 298 1 },
   { fromArticle := 532, fromPara := 1, fromItem := 0, piece := 1, text := "第三百零一条第一款", target := .para 301 1 },
   { fromArticle := 533, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十八条第一款", target := .para 298 1 },
   { fromArticle := 539, fromPara := 2, fromItem := 0, piece := 1, text := "第三百零二条", target := .article 302 },
   { fromArticle := 543, fromPara := 1, fromItem := 0, piece := 1, text := "第三百零二条", target := .article 302 },
   { fromArticle := 555, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十七条", target := .article 117 },
   { fromArticle := 555, fromPara := 3, fromItem := 0, piece := 1, text := "第一百一十七条", target := .article 117 },
   { fromArticle := 555, fromPara := 4, fromItem := 0, piece := 1, text := "第一百一十七条", target := .article 117 },
   { fromArticle := 556, fromPara := 2, fromItem := 0, piece := 1, text := "第一百一十七条", target := .article 117 },
   { fromArticle := 631, fromPara := 1, fromItem := 6, piece := 1, text := "第二百六十五条第五款", target := .para 265 5 }]

/-- 《中华人民共和国刑事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f135f46016f1d1b81b01351_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.skeleton to_D_ff8080816f135f46016f1d1b81b01351 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f135f46016f1d1b81b01351_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081713927d10171c3d3ff501ccf.articles to_D_ff8080816f135f46016f1d1b81b01351 = true := by decide +kernel

/-- 引用《中华人民共和国刑法》（`LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92`，2021-03-01 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 492, fromPara := 1, fromItem := 1, piece := 1, text := "第四章", target := .chapter 2 4 }]

/-- 《中华人民共和国刑法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.skeleton to_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081713927d10171c3d3ff501ccf.articles to_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 引用《中华人民共和国国际刑事司法协助法》（`LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d44e17e1415`，2018-10-26 施行的现行文本）1 处，都找得到。 -/
def to_D_ff8080816f135f46016f1d44e17e1415 : List Ref :=
  [{ fromArticle := 674, fromPara := 2, fromItem := 0, piece := 1, text := "第十三条", target := .article 13 }]

/-- 《中华人民共和国国际刑事司法协助法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f135f46016f1d44e17e1415_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d44e17e1415.skeleton to_D_ff8080816f135f46016f1d44e17e1415 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f135f46016f1d44e17e1415_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081713927d10171c3d3ff501ccf.articles to_D_ff8080816f135f46016f1d44e17e1415 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808081713927d10171c3d3ff501ccf
