-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ad1751a3218f
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df6140179ad1751a3218f

/-! # 最高人民法院关于审理侵犯专利权纠纷案件应用法律若干问题的解释（二）：引用其他法律

按目标计一共 9 处。9 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国专利法》（`LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547`，2021-06-01 施行的现行文本）7 处，都找得到。其中 7 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808081752b7d430175e4651cbd1547 : List Ref :=
  [{ fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第二十六条第三款", target := .para 26 3 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 3, text := "第四款", target := .para 26 4 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "第十三条", target := .article 13 },
   { fromArticle := 18, fromPara := 3, fromItem := 0, piece := 3, text := "第十三条", target := .article 13 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "第十一条", target := .article 11 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "第十一条", target := .article 11 },
   { fromArticle := 27, fromPara := 1, fromItem := 0, piece := 1, text := "第六十五条第一款", target := .para 65 1 }]

/-- 《中华人民共和国专利法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808081752b7d430175e4651cbd1547_found : unresolved LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547.skeleton to_D_ff808081752b7d430175e4651cbd1547 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808081752b7d430175e4651cbd1547_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ad1751a3218f.articles to_D_ff808081752b7d430175e4651cbd1547 = true := by decide +kernel

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）2 处，都找得到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百六十九条", target := .article 1169 },
   { fromArticle := 21, fromPara := 2, fromItem := 0, piece := 1, text := "第一千一百六十九条", target := .article 1169 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ad1751a3218f.articles to_CivilCode = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df6140179ad1751a3218f
