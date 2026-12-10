-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e757ac017800561d541abb
import LeanLawCn.CivilCode.Skeleton

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80808177e757ac017800561d541abb

/-! # 最高人民法院关于适用《中华人民共和国民法典》时间效力的若干规定：引用其他法律

按目标计一共 32 处。31 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

没写成定理的：没认出法律名或条号 1 处。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）31 处，都找得到。其中 31 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第一百八十五条", target := .article 185 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第四百零一条", target := .article 401 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 3, text := "第四百二十八条", target := .article 428 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第四百九十六条", target := .article 496 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第五百六十五条第二款", target := .para 565 2 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第五百八十条第一款第一项、第二项、第三项", target := .item 580 1 1 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第五百八十条第一款第一项、第二项、第三项", target := .item 580 1 2 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第五百八十条第一款第一项、第二项、第三项", target := .item 580 1 3 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 3, text := "第五百八十条第二款", target := .para 580 2 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第三编第十六章", target := .chapter 3 16 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百二十五条第一款第四项和第五项", target := .item 1125 1 4 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百二十五条第一款第四项和第五项", target := .item 1125 1 5 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 3, text := "第一千一百二十五条第一款", target := .para 1125 1 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 5, text := "第二款", target := .para 1125 2 },
   { fromArticle := 13, fromPara := 2, fromItem := 0, piece := 1, text := "第一千一百二十五条第一款", target := .para 1125 1 },
   { fromArticle := 13, fromPara := 2, fromItem := 0, piece := 3, text := "第一千一百二十五条第一款", target := .para 1125 1 },
   { fromArticle := 13, fromPara := 2, fromItem := 0, piece := 5, text := "第三款", target := .para 1125 3 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百二十八条第二款", target := .para 1128 2 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 3, text := "第三款", target := .para 1128 3 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百三十六条", target := .article 1136 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百七十六条", target := .article 1176 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百七十七条", target := .article 1177 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "第一千二百一十七条", target := .article 1217 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "第一千二百五十四条", target := .article 1254 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "第三编第四章", target := .chapter 3 4 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "第七百三十四条第二款", target := .para 734 2 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 3, text := "第七百三十四条第二款", target := .para 734 2 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零七十九条第五款", target := .para 1079 5 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百四十二条第三款", target := .para 1142 3 },
   { fromArticle := 25, fromPara := 1, fromItem := 0, piece := 1, text := "第五百六十四条第二款", target := .para 564 2 },
   { fromArticle := 26, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零五十二条第二款", target := .para 1052 2 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e757ac017800561d541abb.articles to_CivilCode = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80808177e757ac017800561d541abb
