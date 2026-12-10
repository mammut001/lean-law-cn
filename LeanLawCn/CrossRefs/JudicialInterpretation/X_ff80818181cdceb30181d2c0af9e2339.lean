-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d2c0af9e2339
import LeanLawCn.CivilCode.Skeleton

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80818181cdceb30181d2c0af9e2339

/-! # 最高人民法院关于适用《中华人民共和国民法典》总则编若干问题的解释：引用其他法律

按目标计一共 52 处。52 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）52 处，都找得到。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第二编", target := .book 2 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 3, text := "第七编", target := .book 7 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 5, text := "第二编", target := .book 2 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 7, text := "第七编", target := .book 7 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 9, text := "第一编", target := .book 1 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第十条", target := .article 10 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第一百三十二条", target := .article 132 },
   { fromArticle := 3, fromPara := 3, fromItem := 0, piece := 1, text := "第七编", target := .book 7 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第二十七条", target := .article 27 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 3, text := "第二十八条", target := .article 28 },
   { fromArticle := 7, fromPara := 2, fromItem := 0, piece := 1, text := "第二十七条第一款", target := .para 27 1 },
   { fromArticle := 8, fromPara := 2, fromItem := 0, piece := 1, text := "第三十条", target := .article 30 },
   { fromArticle := 8, fromPara := 2, fromItem := 0, piece := 3, text := "第二十七条第二款", target := .para 27 2 },
   { fromArticle := 8, fromPara := 2, fromItem := 0, piece := 5, text := "第二十八条", target := .article 28 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第三十一条第二款", target := .para 31 2 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 3, text := "第三十六条第一款", target := .para 36 1 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第三十三条", target := .article 33 },
   { fromArticle := 11, fromPara := 2, fromItem := 0, piece := 1, text := "第三十六条第一款", target := .para 36 1 },
   { fromArticle := 11, fromPara := 2, fromItem := 0, piece := 3, text := "第二款", target := .para 36 2 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第三十九条第一款第二项、第四项", target := .item 39 1 2 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第三十九条第一款第二项、第四项", target := .item 39 1 4 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第四十条", target := .article 40 },
   { fromArticle := 14, fromPara := 1, fromItem := 2, piece := 1, text := "第一千一百二十八条", target := .article 1128 },
   { fromArticle := 14, fromPara := 1, fromItem := 2, piece := 3, text := "第一千一百二十九条", target := .article 1129 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百二十九条", target := .article 1129 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 3, text := "第四十六条", target := .article 46 },
   { fromArticle := 16, fromPara := 2, fromItem := 0, piece := 1, text := "第一千一百二十八条", target := .article 1128 },
   { fromArticle := 16, fromPara := 2, fromItem := 0, piece := 3, text := "第四十六条", target := .article 46 },
   { fromArticle := 16, fromPara := 3, fromItem := 0, piece := 1, text := "第四十六条", target := .article 46 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第四十六条第一款第一项", target := .item 46 1 1 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "第一百三十五条", target := .article 135 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十七条", target := .article 147 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十八条", target := .article 148 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 3, text := "第一百四十九条", target := .article 149 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第一百五十条", target := .article 150 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "第一百五十七条", target := .article 157 },
   { fromArticle := 25, fromPara := 1, fromItem := 0, piece := 1, text := "第一百七十一条", target := .article 171 },
   { fromArticle := 25, fromPara := 1, fromItem := 0, piece := 3, text := "第一百七十二条", target := .article 172 },
   { fromArticle := 26, fromPara := 1, fromItem := 0, piece := 1, text := "第一百六十九条", target := .article 169 },
   { fromArticle := 28, fromPara := 1, fromItem := 0, piece := 1, text := "第一百七十二条", target := .article 172 },
   { fromArticle := 29, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十五条", target := .article 145 },
   { fromArticle := 29, fromPara := 1, fromItem := 0, piece := 3, text := "第一百七十一条", target := .article 171 },
   { fromArticle := 29, fromPara := 1, fromItem := 0, piece := 5, text := "第一百三十七条", target := .article 137 },
   { fromArticle := 30, fromPara := 1, fromItem := 0, piece := 1, text := "第一百八十一条", target := .article 181 },
   { fromArticle := 32, fromPara := 1, fromItem := 0, piece := 1, text := "第一百八十二条", target := .article 182 },
   { fromArticle := 34, fromPara := 1, fromItem := 0, piece := 1, text := "第一百八十三条", target := .article 183 },
   { fromArticle := 35, fromPara := 1, fromItem := 0, piece := 1, text := "第一百八十八条第一款", target := .para 188 1 },
   { fromArticle := 35, fromPara := 1, fromItem := 0, piece := 3, text := "第二款", target := .para 188 2 },
   { fromArticle := 37, fromPara := 1, fromItem := 0, piece := 1, text := "第一百八十八条第二款", target := .para 188 2 },
   { fromArticle := 38, fromPara := 1, fromItem := 0, piece := 1, text := "第一百九十五条", target := .article 195 },
   { fromArticle := 38, fromPara := 1, fromItem := 0, piece := 3, text := "第一百九十五条", target := .article 195 },
   { fromArticle := 38, fromPara := 2, fromItem := 0, piece := 1, text := "第一百九十五条", target := .article 195 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d2c0af9e2339.articles to_CivilCode = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80818181cdceb30181d2c0af9e2339
