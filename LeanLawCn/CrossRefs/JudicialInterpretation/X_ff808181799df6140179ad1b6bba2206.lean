-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ad1b6bba2206
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f217645451b35

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df6140179ad1b6bba2206

/-! # 最高人民法院关于审理商标民事纠纷案件适用法律若干问题的解释：引用其他法律

按目标计一共 22 处。22 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国商标法》（`LeanLawCn.Corpus.Law.D_ff8080816f135f46016f217645451b35`，2019-11-01 施行的现行文本）21 处，都找得到。 -/
def to_D_ff8080816f135f46016f217645451b35 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第五十七条第（七）项", target := .itemOfArticle 57 7 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第十三条第二款", target := .para 13 2 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第四十三条", target := .article 43 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第六十条第一款", target := .para 60 1 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第十三条", target := .article 13 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 3, text := "第五十七条", target := .article 57 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第五十七条", target := .article 57 },
   { fromArticle := 9, fromPara := 2, fromItem := 0, piece := 1, text := "第五十七条第（二）项", target := .itemOfArticle 57 2 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第五十七条", target := .article 57 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第五十七条第（二）项", target := .itemOfArticle 57 2 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第五十七条第（二）项", target := .itemOfArticle 57 2 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第六十三条第一款", target := .para 63 1 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第六十三条第一款", target := .para 63 1 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第六十三条第一款", target := .para 63 1 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第六十三条第三款", target := .para 63 3 },
   { fromArticle := 16, fromPara := 2, fromItem := 0, piece := 1, text := "第六十三条第三款", target := .para 63 3 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第六十三条第一款", target := .para 63 1 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 3, text := "第六十条", target := .article 60 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 5, text := "第六十条第二款", target := .para 60 2 },
   { fromArticle := 22, fromPara := 2, fromItem := 0, piece := 1, text := "第十四条", target := .article 14 },
   { fromArticle := 22, fromPara := 3, fromItem := 0, piece := 1, text := "第十四条", target := .article 14 }]

/-- 《中华人民共和国商标法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f135f46016f217645451b35_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f135f46016f217645451b35.skeleton to_D_ff8080816f135f46016f217645451b35 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f135f46016f217645451b35_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ad1b6bba2206.articles to_D_ff8080816f135f46016f217645451b35 = true := by decide +kernel

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "第一百七十九条", target := .article 179 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ad1b6bba2206.articles to_CivilCode = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df6140179ad1b6bba2206
