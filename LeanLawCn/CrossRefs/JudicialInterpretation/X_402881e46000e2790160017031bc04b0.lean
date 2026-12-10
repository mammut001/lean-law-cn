-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e46000e2790160017031bc04b0
import LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e46000e2790160017031bc04b0

/-! # 最高人民法院关于审理侵犯专利权纠纷案件应用法律若干问题的解释：引用其他法律

按目标计一共 14 处。14 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国专利法》（`LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547`，2021-06-01 施行的现行文本）13 处，都找得到。其中 13 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808081752b7d430175e4651cbd1547 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第五十九条第一款", target := .para 59 1 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第五十九条第一款", target := .para 59 1 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第十一条", target := .article 11 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 3, text := "第十一条", target := .article 11 },
   { fromArticle := 12, fromPara := 2, fromItem := 0, piece := 1, text := "第十一条", target := .article 11 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第十一条", target := .article 11 },
   { fromArticle := 13, fromPara := 2, fromItem := 0, piece := 1, text := "第十一条", target := .article 11 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第六十二条", target := .article 62 },
   { fromArticle := 14, fromPara := 2, fromItem := 0, piece := 1, text := "第六十二条", target := .article 62 },
   { fromArticle := 15, fromPara := 2, fromItem := 0, piece := 1, text := "第六十九条第（二）项", target := .itemOfArticle 69 2 },
   { fromArticle := 15, fromPara := 3, fromItem := 0, piece := 1, text := "第六十九条第（二）项", target := .itemOfArticle 69 2 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第六十五条第一款", target := .para 65 1 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第六十一条第一款", target := .para 61 1 }]

/-- 《中华人民共和国专利法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808081752b7d430175e4651cbd1547_found : unresolved LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547.skeleton to_D_ff808081752b7d430175e4651cbd1547 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808081752b7d430175e4651cbd1547_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e46000e2790160017031bc04b0.articles to_D_ff808081752b7d430175e4651cbd1547 = true := by decide +kernel

/-- 引用《中华人民共和国专利法》（`LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547`，2021-06-01 施行的现行文本）1 处，都找不到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808081752b7d430175e4651cbd1547_missing : List Ref :=
  [{ fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第五十九条第二款", target := .para 59 2 }]

/-- 《中华人民共和国专利法》现行文本里，这些目标都找不到。 -/
theorem to_D_ff808081752b7d430175e4651cbd1547_missing_none : noneResolve LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547.skeleton to_D_ff808081752b7d430175e4651cbd1547_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808081752b7d430175e4651cbd1547_missing_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e46000e2790160017031bc04b0.articles to_D_ff808081752b7d430175e4651cbd1547_missing = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e46000e2790160017031bc04b0
