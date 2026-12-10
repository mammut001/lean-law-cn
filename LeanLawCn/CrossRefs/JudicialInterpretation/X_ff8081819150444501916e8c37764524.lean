-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819150444501916e8c37764524
import LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081819150444501916e8c37764524

/-! # 最高人民法院关于适用《中华人民共和国公司法》时间效力的若干规定：引用其他法律

按目标计一共 30 处。30 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国公司法》（`LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07`，2024-07-01 施行的现行文本）30 处，都找得到。其中 30 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818c9108eb018cb6922f750c07 : List Ref :=
  [{ fromArticle := 1, fromPara := 2, fromItem := 1, piece := 1, text := "第二十六条第二款", target := .para 26 2 },
   { fromArticle := 1, fromPara := 2, fromItem := 2, piece := 1, text := "第二十八条第二款", target := .para 28 2 },
   { fromArticle := 1, fromPara := 2, fromItem := 3, piece := 1, text := "第四十八条第一款", target := .para 48 1 },
   { fromArticle := 1, fromPara := 2, fromItem := 4, piece := 1, text := "第八十四条第二款", target := .para 84 2 },
   { fromArticle := 1, fromPara := 2, fromItem := 5, piece := 1, text := "第二百一十一条", target := .article 211 },
   { fromArticle := 1, fromPara := 2, fromItem := 5, piece := 3, text := "第二百二十六条", target := .article 226 },
   { fromArticle := 1, fromPara := 2, fromItem := 6, piece := 1, text := "第二百一十二条", target := .article 212 },
   { fromArticle := 1, fromPara := 2, fromItem := 7, piece := 1, text := "第二百二十四条第三款", target := .para 224 3 },
   { fromArticle := 2, fromPara := 1, fromItem := 1, piece := 1, text := "第十四条第二款", target := .para 14 2 },
   { fromArticle := 2, fromPara := 1, fromItem := 2, piece := 1, text := "第二百一十四条", target := .article 214 },
   { fromArticle := 2, fromPara := 1, fromItem := 3, piece := 1, text := "第二百一十九条", target := .article 219 },
   { fromArticle := 3, fromPara := 1, fromItem := 1, piece := 1, text := "第一百四十条第二款", target := .para 140 2 },
   { fromArticle := 3, fromPara := 1, fromItem := 2, piece := 1, text := "第一百四十一条", target := .article 141 },
   { fromArticle := 3, fromPara := 1, fromItem := 3, piece := 1, text := "第一百六十三条", target := .article 163 },
   { fromArticle := 4, fromPara := 1, fromItem := 1, piece := 1, text := "第八十八条第一款", target := .para 88 1 },
   { fromArticle := 4, fromPara := 1, fromItem := 2, piece := 1, text := "第八十九条第三款", target := .para 89 3 },
   { fromArticle := 4, fromPara := 1, fromItem := 2, piece := 3, text := "第四款", target := .para 89 4 },
   { fromArticle := 4, fromPara := 1, fromItem := 3, piece := 1, text := "第一百六十一条", target := .article 161 },
   { fromArticle := 4, fromPara := 1, fromItem := 4, piece := 1, text := "第一百八十条", target := .article 180 },
   { fromArticle := 4, fromPara := 1, fromItem := 5, piece := 1, text := "第一百九十二条", target := .article 192 },
   { fromArticle := 5, fromPara := 1, fromItem := 1, piece := 1, text := "第一百五十七条", target := .article 157 },
   { fromArticle := 5, fromPara := 1, fromItem := 2, piece := 1, text := "第一百八十一条", target := .article 181 },
   { fromArticle := 5, fromPara := 1, fromItem := 2, piece := 3, text := "第一百八十二条第一款", target := .para 182 1 },
   { fromArticle := 5, fromPara := 1, fromItem := 2, piece := 5, text := "第一百八十三条", target := .article 183 },
   { fromArticle := 5, fromPara := 1, fromItem := 2, piece := 7, text := "第一百八十四条", target := .article 184 },
   { fromArticle := 5, fromPara := 1, fromItem := 3, piece := 1, text := "第一百八十三条", target := .article 183 },
   { fromArticle := 5, fromPara := 1, fromItem := 3, piece := 3, text := "第一百八十四条", target := .article 184 },
   { fromArticle := 5, fromPara := 1, fromItem := 4, piece := 1, text := "第一百八十二条", target := .article 182 },
   { fromArticle := 5, fromPara := 1, fromItem := 4, piece := 3, text := "第二百六十五条第四项", target := .itemOfArticle 265 4 },
   { fromArticle := 6, fromPara := 2, fromItem := 0, piece := 1, text := "第二百三十二条", target := .article 232 }]

/-- 《中华人民共和国公司法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818c9108eb018cb6922f750c07_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07.skeleton to_D_ff8081818c9108eb018cb6922f750c07 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818c9108eb018cb6922f750c07_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819150444501916e8c37764524.articles to_D_ff8081818c9108eb018cb6922f750c07 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081819150444501916e8c37764524
