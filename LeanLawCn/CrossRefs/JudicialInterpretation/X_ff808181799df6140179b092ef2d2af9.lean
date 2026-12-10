-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179b092ef2d2af9
import LeanLawCn.CivilCode.Skeleton

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df6140179b092ef2d2af9

/-! # 最高人民法院关于审理建筑物区分所有权纠纷案件适用法律若干问题的解释：引用其他法律

按目标计一共 15 处。15 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）15 处，都找得到。其中 15 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十九条至第二百三十一条", target := .articleRange 229 231 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 3, text := "第二编第六章", target := .chapter 2 6 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 1, text := "第二编第六章", target := .chapter 2 6 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第二编第六章", target := .chapter 2 6 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第二编第六章", target := .chapter 2 6 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第二百七十六条", target := .article 276 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第二百七十五条第二款", target := .para 275 2 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第二百七十八条第一款第（九）项", target := .item 278 1 9 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第二百七十八条第二款", target := .para 278 2 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 3, text := "第二百八十三条", target := .article 283 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第二百七十八条第二款", target := .para 278 2 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第二百七十九条", target := .article 279 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第二百七十九条", target := .article 279 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十条第二款", target := .para 280 2 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十六条第二款", target := .para 286 2 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179b092ef2d2af9.articles to_CivilCode = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df6140179b092ef2d2af9
