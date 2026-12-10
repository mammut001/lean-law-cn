-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_2c90e5ba65c68cf70167f29d0e604ec4
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf72f7a0613
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_2c90e5ba65c68cf70167f29d0e604ec4

/-! # 最高人民法院关于适用《中华人民共和国行政诉讼法》的解释：引用其他法律

按目标计一共 70 处。70 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国行政诉讼法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f`，2017-07-01 施行的现行文本）69 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf858550a0f : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第十三条第一项", target := .itemOfArticle 13 1 },
   { fromArticle := 2, fromPara := 2, fromItem := 0, piece := 1, text := "第十三条第二项", target := .itemOfArticle 13 2 },
   { fromArticle := 2, fromPara := 3, fromItem := 0, piece := 1, text := "第十三条第三项", target := .itemOfArticle 13 3 },
   { fromArticle := 2, fromPara := 4, fromItem := 0, piece := 1, text := "第十三条第四项", target := .itemOfArticle 13 4 },
   { fromArticle := 3, fromPara := 2, fromItem := 0, piece := 1, text := "第十八条第二款", target := .para 18 2 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第十五条第三项", target := .itemOfArticle 15 3 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第五十二条", target := .article 52 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第十九条", target := .article 19 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第二十条", target := .article 20 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第二十五条第一款", target := .para 25 1 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第二十五条第二款", target := .para 25 2 },
   { fromArticle := 20, fromPara := 3, fromItem := 0, piece := 1, text := "第二十六条", target := .article 26 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第二十六条第二款", target := .para 26 2 },
   { fromArticle := 27, fromPara := 3, fromItem := 0, piece := 2, text := "第二十七条", target := .article 27 },
   { fromArticle := 29, fromPara := 1, fromItem := 0, piece := 1, text := "第二十八条", target := .article 28 },
   { fromArticle := 29, fromPara := 2, fromItem := 0, piece := 1, text := "第二十八条", target := .article 28 },
   { fromArticle := 29, fromPara := 3, fromItem := 0, piece := 1, text := "第二十八条", target := .article 28 },
   { fromArticle := 30, fromPara := 3, fromItem := 0, piece := 1, text := "第二十九条", target := .article 29 },
   { fromArticle := 30, fromPara := 3, fromItem := 0, piece := 3, text := "第九十条", target := .article 90 },
   { fromArticle := 32, fromPara := 1, fromItem := 0, piece := 1, text := "第三十一条第二款第二项", target := .item 31 2 2 },
   { fromArticle := 33, fromPara := 1, fromItem := 0, piece := 1, text := "第三十一条第二款第三项", target := .item 31 2 3 },
   { fromArticle := 34, fromPara := 1, fromItem := 0, piece := 1, text := "第三十六条第一款", target := .para 36 1 },
   { fromArticle := 37, fromPara := 1, fromItem := 0, piece := 1, text := "第三十九条", target := .article 39 },
   { fromArticle := 43, fromPara := 1, fromItem := 0, piece := 1, text := "第四十三条第三款", target := .para 43 3 },
   { fromArticle := 46, fromPara := 3, fromItem := 0, piece := 1, text := "第五十九条", target := .article 59 },
   { fromArticle := 47, fromPara := 1, fromItem := 0, piece := 1, text := "第三十八条第二款", target := .para 38 2 },
   { fromArticle := 49, fromPara := 1, fromItem := 0, piece := 1, text := "第五十一条第二款", target := .para 51 2 },
   { fromArticle := 50, fromPara := 1, fromItem := 0, piece := 1, text := "第八十一条", target := .article 81 },
   { fromArticle := 50, fromPara := 1, fromItem := 0, piece := 3, text := "第八十三条", target := .article 83 },
   { fromArticle := 50, fromPara := 1, fromItem := 0, piece := 5, text := "第八十八条", target := .article 88 },
   { fromArticle := 50, fromPara := 2, fromItem := 0, piece := 1, text := "第八十一条", target := .article 81 },
   { fromArticle := 50, fromPara := 2, fromItem := 0, piece := 3, text := "第八十八条", target := .article 88 },
   { fromArticle := 53, fromPara := 2, fromItem := 0, piece := 1, text := "第五十一条", target := .article 51 },
   { fromArticle := 54, fromPara := 1, fromItem := 0, piece := 1, text := "第四十九条", target := .article 49 },
   { fromArticle := 55, fromPara := 1, fromItem := 0, piece := 1, text := "第五十一条", target := .article 51 },
   { fromArticle := 56, fromPara := 2, fromItem := 0, piece := 1, text := "第四十五条", target := .article 45 },
   { fromArticle := 65, fromPara := 1, fromItem := 0, piece := 1, text := "第四十六条第二款", target := .para 46 2 },
   { fromArticle := 66, fromPara := 1, fromItem := 0, piece := 1, text := "第四十七条第一款", target := .para 47 1 },
   { fromArticle := 67, fromPara := 1, fromItem := 0, piece := 1, text := "第四十九条第二项", target := .itemOfArticle 49 2 },
   { fromArticle := 68, fromPara := 1, fromItem := 0, piece := 1, text := "第四十九条第三项", target := .itemOfArticle 49 3 },
   { fromArticle := 69, fromPara := 1, fromItem := 1, piece := 1, text := "第四十九条", target := .article 49 },
   { fromArticle := 69, fromPara := 1, fromItem := 2, piece := 1, text := "第四十八条", target := .article 48 },
   { fromArticle := 73, fromPara := 1, fromItem := 0, piece := 1, text := "第二十七条", target := .article 27 },
   { fromArticle := 79, fromPara := 3, fromItem := 0, piece := 1, text := "第五十八条", target := .article 58 },
   { fromArticle := 83, fromPara := 1, fromItem := 0, piece := 1, text := "第五十九条", target := .article 59 },
   { fromArticle := 84, fromPara := 1, fromItem := 0, piece := 1, text := "第六十条第一款", target := .para 60 1 },
   { fromArticle := 90, fromPara := 1, fromItem := 0, piece := 1, text := "第七十一条", target := .article 71 },
   { fromArticle := 90, fromPara := 2, fromItem := 0, piece := 1, text := "第七十一条", target := .article 71 },
   { fromArticle := 90, fromPara := 3, fromItem := 0, piece := 1, text := "第七十条", target := .article 70 },
   { fromArticle := 90, fromPara := 3, fromItem := 0, piece := 3, text := "第七十一条", target := .article 71 },
   { fromArticle := 90, fromPara := 3, fromItem := 0, piece := 5, text := "第九十六条", target := .article 96 },
   { fromArticle := 91, fromPara := 1, fromItem := 0, piece := 1, text := "第七十二条", target := .article 72 },
   { fromArticle := 92, fromPara := 1, fromItem := 0, piece := 1, text := "第七十三条", target := .article 73 },
   { fromArticle := 96, fromPara := 1, fromItem := 0, piece := 1, text := "第七十四条第一款第二项", target := .item 74 1 2 },
   { fromArticle := 99, fromPara := 1, fromItem := 0, piece := 1, text := "第七十五条", target := .article 75 },
   { fromArticle := 102, fromPara := 1, fromItem := 0, piece := 1, text := "第八十二条", target := .article 82 },
   { fromArticle := 115, fromPara := 4, fromItem := 0, piece := 1, text := "第九十一条第二项、第三项、第七项、第八项", target := .itemOfArticle 91 2 },
   { fromArticle := 115, fromPara := 4, fromItem := 0, piece := 1, text := "第九十一条第二项、第三项、第七项、第八项", target := .itemOfArticle 91 3 },
   { fromArticle := 115, fromPara := 4, fromItem := 0, piece := 1, text := "第九十一条第二项、第三项、第七项、第八项", target := .itemOfArticle 91 7 },
   { fromArticle := 115, fromPara := 4, fromItem := 0, piece := 1, text := "第九十一条第二项、第三项、第七项、第八项", target := .itemOfArticle 91 8 },
   { fromArticle := 124, fromPara := 1, fromItem := 0, piece := 1, text := "第九十一条", target := .article 91 },
   { fromArticle := 126, fromPara := 1, fromItem := 0, piece := 1, text := "第九十二条", target := .article 92 },
   { fromArticle := 128, fromPara := 1, fromItem := 0, piece := 1, text := "第三条第三款", target := .para 3 3 },
   { fromArticle := 130, fromPara := 1, fromItem := 0, piece := 1, text := "第三条第三款", target := .para 3 3 },
   { fromArticle := 133, fromPara := 1, fromItem := 0, piece := 1, text := "第二十六条第二款", target := .para 26 2 },
   { fromArticle := 137, fromPara := 1, fromItem := 0, piece := 1, text := "第六十一条", target := .article 61 },
   { fromArticle := 146, fromPara := 1, fromItem := 0, piece := 1, text := "第五十三条", target := .article 53 },
   { fromArticle := 148, fromPara := 2, fromItem := 0, piece := 1, text := "第六十四条", target := .article 64 },
   { fromArticle := 155, fromPara := 1, fromItem := 0, piece := 1, text := "第九十七条", target := .article 97 }]

/-- 《中华人民共和国行政诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.skeleton to_D_2c909fdd678bf17901678bf858550a0f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_2c90e5ba65c68cf70167f29d0e604ec4.articles to_D_2c909fdd678bf17901678bf858550a0f = true := by decide +kernel

/-- 引用《中华人民共和国行政强制法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf72f7a0613`，2012-01-01 施行的现行文本）1 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf72f7a0613 : List Ref :=
  [{ fromArticle := 155, fromPara := 2, fromItem := 0, piece := 1, text := "第五十五条", target := .article 55 }]

/-- 《中华人民共和国行政强制法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf72f7a0613_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf72f7a0613.skeleton to_D_2c909fdd678bf17901678bf72f7a0613 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf72f7a0613_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_2c90e5ba65c68cf70167f29d0e604ec4.articles to_D_2c909fdd678bf17901678bf72f7a0613 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_2c90e5ba65c68cf70167f29d0e604ec4
