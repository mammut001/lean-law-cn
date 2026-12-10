-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b09685cf1802
import LeanLawCn.CivilCode.Skeleton

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799def980179b09685cf1802

/-! # 最高人民法院关于审理买卖合同纠纷案件适用法律问题的解释：引用其他法律

按目标计一共 22 处。22 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）22 处，都找得到。其中 22 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第五百一十条", target := .article 510 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第六百二十九条", target := .article 629 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第五百九十九条", target := .article 599 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第六百零三条第二款第一项", target := .item 603 2 1 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 3, text := "第六百零七条第二款", target := .para 607 2 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第六百二十一条第二款", target := .para 621 2 },
   { fromArticle := 12, fromPara := 2, fromItem := 0, piece := 1, text := "第六百二十一条第二款", target := .para 621 2 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第六百二十一条", target := .article 621 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第五百八十二条", target := .article 582 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "第五百六十三条第一款第四项", target := .item 563 1 4 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "第五百八十五条第二款", target := .para 585 2 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第五百八十四条", target := .article 584 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 3, text := "第五百九十一条", target := .article 591 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 5, text := "第五百九十二条", target := .article 592 },
   { fromArticle := 25, fromPara := 1, fromItem := 0, piece := 1, text := "第六百四十一条", target := .article 641 },
   { fromArticle := 26, fromPara := 2, fromItem := 0, piece := 1, text := "第六百四十二条第一款第三项", target := .item 642 1 3 },
   { fromArticle := 26, fromPara := 2, fromItem := 0, piece := 3, text := "第三百一十一条", target := .article 311 },
   { fromArticle := 27, fromPara := 1, fromItem := 0, piece := 1, text := "第六百三十四条第一款", target := .para 634 1 },
   { fromArticle := 27, fromPara := 2, fromItem := 0, piece := 1, text := "第六百三十四条第一款", target := .para 634 1 },
   { fromArticle := 32, fromPara := 1, fromItem := 0, piece := 1, text := "第四百六十七条", target := .article 467 },
   { fromArticle := 32, fromPara := 1, fromItem := 0, piece := 3, text := "第六百四十六条", target := .article 646 },
   { fromArticle := 32, fromPara := 2, fromItem := 0, piece := 1, text := "第六百四十六条", target := .article 646 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b09685cf1802.articles to_CivilCode = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799def980179b09685cf1802
