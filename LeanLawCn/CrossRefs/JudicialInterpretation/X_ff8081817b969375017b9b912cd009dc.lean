-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b969375017b9b912cd009dc
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.Corpus.Law.D_ff8081817ab231eb017abd617ef70519
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081817b969375017b9b912cd009dc

/-! # 最高人民法院关于适用《中华人民共和国刑事诉讼法》的解释：引用其他法律

按目标计一共 109 处。108 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

没写成定理的：没认出法律名或条号 1 处。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国刑法》（`LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92`，2021-03-01 施行的现行文本）20 处，都找得到。其中 20 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 1, piece := 1, text := "第二百四十六条", target := .article 246 },
   { fromArticle := 1, fromPara := 1, fromItem := 1, piece := 3, text := "第二百五十七条第一款", target := .para 257 1 },
   { fromArticle := 1, fromPara := 1, fromItem := 1, piece := 5, text := "第二百六十条第一款", target := .para 260 1 },
   { fromArticle := 1, fromPara := 1, fromItem := 1, piece := 7, text := "第二百七十条", target := .article 270 },
   { fromArticle := 1, fromPara := 1, fromItem := 2, piece := 1, text := "第二百三十四条第一款", target := .para 234 1 },
   { fromArticle := 1, fromPara := 1, fromItem := 2, piece := 3, text := "第二百四十五条", target := .article 245 },
   { fromArticle := 1, fromPara := 1, fromItem := 2, piece := 5, text := "第二百五十二条", target := .article 252 },
   { fromArticle := 1, fromPara := 1, fromItem := 2, piece := 7, text := "第二百五十八条", target := .article 258 },
   { fromArticle := 1, fromPara := 1, fromItem := 2, piece := 9, text := "第二百六十一条", target := .article 261 },
   { fromArticle := 1, fromPara := 1, fromItem := 2, piece := 11, text := "第三章第一节", target := .chapterSection 2 3 1 },
   { fromArticle := 1, fromPara := 1, fromItem := 2, piece := 13, text := "第三章第七节", target := .chapterSection 2 3 7 },
   { fromArticle := 1, fromPara := 1, fromItem := 2, piece := 15, text := "第四章", target := .chapter 2 4 },
   { fromArticle := 415, fromPara := 1, fromItem := 0, piece := 1, text := "第六十三条第二款", target := .para 63 2 },
   { fromArticle := 475, fromPara := 1, fromItem := 2, piece := 1, text := "第七条", target := .article 7 },
   { fromArticle := 475, fromPara := 1, fromItem := 2, piece := 3, text := "第十条", target := .article 10 },
   { fromArticle := 475, fromPara := 1, fromItem := 3, piece := 1, text := "第八条", target := .article 8 },
   { fromArticle := 475, fromPara := 1, fromItem := 3, piece := 3, text := "第十条", target := .article 10 },
   { fromArticle := 475, fromPara := 1, fromItem := 4, piece := 1, text := "第九条", target := .article 9 },
   { fromArticle := 529, fromPara := 1, fromItem := 4, piece := 1, text := "第五十三条", target := .article 53 },
   { fromArticle := 609, fromPara := 1, fromItem := 2, piece := 1, text := "第二章", target := .chapter 2 2 }]

/-- 《中华人民共和国刑法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.skeleton to_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b969375017b9b912cd009dc.articles to_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 引用《中华人民共和国刑事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351`，2018-10-26 施行的现行文本）85 处，都找得到。 -/
def to_D_ff8080816f135f46016f1d1b81b01351 : List Ref :=
  [{ fromArticle := 33, fromPara := 1, fromItem := 0, piece := 1, text := "第三十条", target := .article 30 },
   { fromArticle := 35, fromPara := 2, fromItem := 0, piece := 1, text := "第二十九条", target := .article 29 },
   { fromArticle := 35, fromPara := 2, fromItem := 0, piece := 3, text := "第三十条", target := .article 30 },
   { fromArticle := 36, fromPara := 1, fromItem := 1, piece := 1, text := "第二十九条", target := .article 29 },
   { fromArticle := 36, fromPara := 1, fromItem := 1, piece := 3, text := "第三十条", target := .article 30 },
   { fromArticle := 36, fromPara := 1, fromItem := 2, piece := 1, text := "第二十九条", target := .article 29 },
   { fromArticle := 36, fromPara := 1, fromItem := 2, piece := 3, text := "第三十条", target := .article 30 },
   { fromArticle := 63, fromPara := 1, fromItem := 0, piece := 1, text := "第三十三条", target := .article 33 },
   { fromArticle := 74, fromPara := 1, fromItem := 0, piece := 1, text := "第五十六条", target := .article 56 },
   { fromArticle := 79, fromPara := 1, fromItem := 0, piece := 1, text := "第一百九十六条", target := .article 196 },
   { fromArticle := 87, fromPara := 1, fromItem := 6, piece := 1, text := "第二百八十一条第一款", target := .para 281 1 },
   { fromArticle := 137, fromPara := 1, fromItem := 0, piece := 1, text := "第五十六条", target := .article 56 },
   { fromArticle := 150, fromPara := 1, fromItem := 0, piece := 1, text := "第六十七条第一款", target := .para 67 1 },
   { fromArticle := 153, fromPara := 1, fromItem := 0, piece := 1, text := "第七十二条第一款", target := .para 72 1 },
   { fromArticle := 158, fromPara := 1, fromItem := 0, piece := 1, text := "第七十一条第一款", target := .para 71 1 },
   { fromArticle := 158, fromPara := 1, fromItem := 0, piece := 3, text := "第二款", target := .para 71 2 },
   { fromArticle := 160, fromPara := 1, fromItem := 0, piece := 1, text := "第七十四条第一款", target := .para 74 1 },
   { fromArticle := 160, fromPara := 1, fromItem := 0, piece := 3, text := "第二款", target := .para 74 2 },
   { fromArticle := 163, fromPara := 1, fromItem := 0, piece := 1, text := "第八十一条第一款", target := .para 81 1 },
   { fromArticle := 163, fromPara := 1, fromItem := 0, piece := 3, text := "第三款", target := .para 81 3 },
   { fromArticle := 178, fromPara := 1, fromItem := 0, piece := 1, text := "第一百零一条", target := .article 101 },
   { fromArticle := 186, fromPara := 1, fromItem := 0, piece := 1, text := "第一百零一条", target := .article 101 },
   { fromArticle := 210, fromPara := 1, fromItem := 0, piece := 1, text := "第一百五十八条", target := .article 158 },
   { fromArticle := 218, fromPara := 1, fromItem := 10, piece := 1, text := "第十六条第二项至第六项", target := .itemOfArticle 16 2 },
   { fromArticle := 218, fromPara := 1, fromItem := 10, piece := 1, text := "第十六条第二项至第六项", target := .itemOfArticle 16 3 },
   { fromArticle := 218, fromPara := 1, fromItem := 10, piece := 1, text := "第十六条第二项至第六项", target := .itemOfArticle 16 4 },
   { fromArticle := 218, fromPara := 1, fromItem := 10, piece := 1, text := "第十六条第二项至第六项", target := .itemOfArticle 16 5 },
   { fromArticle := 218, fromPara := 1, fromItem := 10, piece := 1, text := "第十六条第二项至第六项", target := .itemOfArticle 16 6 },
   { fromArticle := 219, fromPara := 1, fromItem := 2, piece := 1, text := "第十六条第二项至第六项", target := .itemOfArticle 16 2 },
   { fromArticle := 219, fromPara := 1, fromItem := 2, piece := 1, text := "第十六条第二项至第六项", target := .itemOfArticle 16 3 },
   { fromArticle := 219, fromPara := 1, fromItem := 2, piece := 1, text := "第十六条第二项至第六项", target := .itemOfArticle 16 4 },
   { fromArticle := 219, fromPara := 1, fromItem := 2, piece := 1, text := "第十六条第二项至第六项", target := .itemOfArticle 16 5 },
   { fromArticle := 219, fromPara := 1, fromItem := 2, piece := 1, text := "第十六条第二项至第六项", target := .itemOfArticle 16 6 },
   { fromArticle := 219, fromPara := 1, fromItem := 5, piece := 1, text := "第二百条第三项", target := .itemOfArticle 200 3 },
   { fromArticle := 219, fromPara := 1, fromItem := 7, piece := 1, text := "第一百六十条第二款", target := .para 160 2 },
   { fromArticle := 222, fromPara := 3, fromItem := 0, piece := 1, text := "第二百八十五条", target := .article 285 },
   { fromArticle := 298, fromPara := 1, fromItem := 0, piece := 3, text := "第二百条第三项", target := .itemOfArticle 200 3 },
   { fromArticle := 314, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零六条第一款", target := .para 206 1 },
   { fromArticle := 316, fromPara := 1, fromItem := 1, piece := 1, text := "第二百一十条", target := .article 210 },
   { fromArticle := 328, fromPara := 2, fromItem := 0, piece := 1, text := "第二百一十条第三项", target := .itemOfArticle 210 3 },
   { fromArticle := 333, fromPara := 1, fromItem := 0, piece := 1, text := "第二百条", target := .article 200 },
   { fromArticle := 347, fromPara := 1, fromItem := 0, piece := 1, text := "第十五条", target := .article 15 },
   { fromArticle := 347, fromPara := 2, fromItem := 0, piece := 1, text := "第十五条", target := .article 15 },
   { fromArticle := 347, fromPara := 3, fromItem := 0, piece := 1, text := "第十五条", target := .article 15 },
   { fromArticle := 356, fromPara := 2, fromItem := 0, piece := 3, text := "第十五条", target := .article 15 },
   { fromArticle := 361, fromPara := 1, fromItem := 0, piece := 1, text := "第三十五条第一款", target := .para 35 1 },
   { fromArticle := 377, fromPara := 1, fromItem := 0, piece := 1, text := "第二百三十六条第一款第三项", target := .item 236 1 3 },
   { fromArticle := 393, fromPara := 1, fromItem := 0, piece := 1, text := "第二百三十四条", target := .article 234 },
   { fromArticle := 394, fromPara := 1, fromItem := 0, piece := 1, text := "第二百三十八条", target := .article 238 },
   { fromArticle := 406, fromPara := 1, fromItem := 0, piece := 1, text := "第二百三十八条", target := .article 238 },
   { fromArticle := 419, fromPara := 1, fromItem := 0, piece := 1, text := "第二百四十三条", target := .article 243 },
   { fromArticle := 433, fromPara := 1, fromItem := 0, piece := 5, text := "第二百三十八条", target := .article 238 },
   { fromArticle := 433, fromPara := 1, fromItem := 0, piece := 7, text := "第二百三十九条", target := .article 239 },
   { fromArticle := 457, fromPara := 2, fromItem := 0, piece := 1, text := "第二百五十三条", target := .article 253 },
   { fromArticle := 458, fromPara := 1, fromItem := 0, piece := 1, text := "第二百五十三条第一项", target := .itemOfArticle 253 1 },
   { fromArticle := 459, fromPara := 1, fromItem := 0, piece := 1, text := "第二百五十三条", target := .article 253 },
   { fromArticle := 466, fromPara := 3, fromItem := 0, piece := 1, text := "第二百九十六条", target := .article 296 },
   { fromArticle := 466, fromPara := 3, fromItem := 0, piece := 3, text := "第二百九十七条", target := .article 297 },
   { fromArticle := 476, fromPara := 1, fromItem := 0, piece := 1, text := "第二十一条至第二十三条", target := .articleRange 21 23 },
   { fromArticle := 476, fromPara := 1, fromItem := 0, piece := 3, text := "第二十四条", target := .article 24 },
   { fromArticle := 488, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零八条第一款", target := .para 208 1 },
   { fromArticle := 488, fromPara := 1, fromItem := 0, piece := 3, text := "第二百四十三条", target := .article 243 },
   { fromArticle := 515, fromPara := 1, fromItem := 0, piece := 1, text := "第二百六十五条第一款", target := .para 265 1 },
   { fromArticle := 515, fromPara := 1, fromItem := 0, piece := 3, text := "第二款", target := .para 265 2 },
   { fromArticle := 552, fromPara := 1, fromItem := 0, piece := 1, text := "第二十七条", target := .article 27 },
   { fromArticle := 555, fromPara := 2, fromItem := 0, piece := 1, text := "第二百八十一条第二款", target := .para 281 2 },
   { fromArticle := 587, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十八条", target := .article 288 },
   { fromArticle := 588, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十八条", target := .article 288 },
   { fromArticle := 598, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十一条第一款", target := .para 291 1 },
   { fromArticle := 599, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十一条第一款", target := .para 291 1 },
   { fromArticle := 600, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十一条第一款", target := .para 291 1 },
   { fromArticle := 601, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十一条第一款", target := .para 291 1 },
   { fromArticle := 602, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十一条第一款", target := .para 291 1 },
   { fromArticle := 603, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十一条第一款", target := .para 291 1 },
   { fromArticle := 604, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十一条第一款", target := .para 291 1 },
   { fromArticle := 604, fromPara := 3, fromItem := 0, piece := 1, text := "第二百九十一条第一款", target := .para 291 1 },
   { fromArticle := 605, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十六条", target := .article 296 },
   { fromArticle := 609, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十八条", target := .article 298 },
   { fromArticle := 610, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十八条第一款", target := .para 298 1 },
   { fromArticle := 616, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十九条第二款", target := .para 299 2 },
   { fromArticle := 616, fromPara := 1, fromItem := 0, piece := 3, text := "第三百条第二款", target := .para 300 2 },
   { fromArticle := 621, fromPara := 1, fromItem := 2, piece := 1, text := "第二百九十八条第一款", target := .para 298 1 },
   { fromArticle := 626, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十八条第一款", target := .para 298 1 },
   { fromArticle := 626, fromPara := 1, fromItem := 0, piece := 3, text := "第二百九十一条第一款", target := .para 291 1 },
   { fromArticle := 637, fromPara := 1, fromItem := 1, piece := 1, text := "第三百零二条", target := .article 302 }]

/-- 《中华人民共和国刑事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f135f46016f1d1b81b01351_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.skeleton to_D_ff8080816f135f46016f1d1b81b01351 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f135f46016f1d1b81b01351_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b969375017b9b912cd009dc.articles to_D_ff8080816f135f46016f1d1b81b01351 = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 189, fromPara := 3, fromItem := 0, piece := 1, text := "第一百条至第一百零五条", target := .articleRange 100 105 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b969375017b9b912cd009dc.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）1 处，都找不到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d_missing : List Ref :=
  [{ fromArticle := 189, fromPara := 3, fromItem := 0, piece := 3, text := "第一百零一条第三款", target := .para 101 3 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找不到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_missing_none : noneResolve LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_missing_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b969375017b9b912cd009dc.articles to_D_ff8081818a21dc13018b425303b7086d_missing = true := by decide +kernel

/-- 引用《中华人民共和国道路交通安全法》（`LeanLawCn.Corpus.Law.D_ff8081817ab231eb017abd617ef70519`，2021-04-29 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081817ab231eb017abd617ef70519 : List Ref :=
  [{ fromArticle := 192, fromPara := 3, fromItem := 0, piece := 1, text := "《中华人民共和国道路交通安全法》第七十六条", target := .article 76 }]

/-- 《中华人民共和国道路交通安全法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081817ab231eb017abd617ef70519_found : unresolved LeanLawCn.Corpus.Law.D_ff8081817ab231eb017abd617ef70519.skeleton to_D_ff8081817ab231eb017abd617ef70519 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081817ab231eb017abd617ef70519_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b969375017b9b912cd009dc.articles to_D_ff8081817ab231eb017abd617ef70519 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081817b969375017b9b912cd009dc
