-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179ad2437231456
import LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df4000179ad2437231456

/-! # 最高人民法院关于审理专利纠纷案件适用法律问题的若干规定：引用其他法律

按目标计一共 8 处。8 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国专利法》（`LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547`，2021-06-01 施行的现行文本）7 处，都找得到。其中 7 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808081752b7d430175e4651cbd1547 : List Ref :=
  [{ fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第二十三条第三款", target := .para 23 3 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第五十九条第一款", target := .para 59 1 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第六十五条", target := .article 65 },
   { fromArticle := 14, fromPara := 2, fromItem := 0, piece := 1, text := "第六十五条", target := .article 65 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第六十五条", target := .article 65 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "第十一条", target := .article 11 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 3, text := "第六十九条", target := .article 69 }]

/-- 《中华人民共和国专利法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808081752b7d430175e4651cbd1547_found : unresolved LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547.skeleton to_D_ff808081752b7d430175e4651cbd1547 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808081752b7d430175e4651cbd1547_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179ad2437231456.articles to_D_ff808081752b7d430175e4651cbd1547 = true := by decide +kernel

/-- 引用《中华人民共和国专利法》（`LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547`，2021-06-01 施行的现行文本）1 处，都找不到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808081752b7d430175e4651cbd1547_missing : List Ref :=
  [{ fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第六十五条第二款", target := .para 65 2 }]

/-- 《中华人民共和国专利法》现行文本里，这些目标都找不到。 -/
theorem to_D_ff808081752b7d430175e4651cbd1547_missing_none : noneResolve LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547.skeleton to_D_ff808081752b7d430175e4651cbd1547_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808081752b7d430175e4651cbd1547_missing_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179ad2437231456.articles to_D_ff808081752b7d430175e4651cbd1547_missing = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df4000179ad2437231456
