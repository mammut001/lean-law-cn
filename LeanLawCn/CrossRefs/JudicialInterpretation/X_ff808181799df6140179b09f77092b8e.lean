-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179b09f77092b8e
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f2104531f1774

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df6140179b09f77092b8e

/-! # 最高人民法院关于审理涉及农村土地承包纠纷案件适用法律问题的解释：引用其他法律

按目标计一共 9 处。9 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《最高人民法院关于适用《中华人民共和国民事诉讼法》的解释》（`LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070`，2022-04-10 施行的现行文本）2 处，都找得到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff80818181cdceb30181d801c31c4070 : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》第二百一十五条", target := .article 215 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 3, text := "第二百一十六条", target := .article 216 }]

/-- 《最高人民法院关于适用《中华人民共和国民事诉讼法》的解释》现行文本里，这些目标都找得到。 -/
theorem to_D_ff80818181cdceb30181d801c31c4070_found : unresolved LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070.skeleton to_D_ff80818181cdceb30181d801c31c4070 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff80818181cdceb30181d801c31c4070_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179b09f77092b8e.articles to_D_ff80818181cdceb30181d801c31c4070 = true := by decide +kernel

/-- 引用《中华人民共和国农村土地承包法》（`LeanLawCn.Corpus.Law.D_ff8080816f135f46016f2104531f1774`，2019-01-01 施行的现行文本）6 处，都找得到。 -/
def to_D_ff8080816f135f46016f2104531f1774 : List Ref :=
  [{ fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第二十七条", target := .article 27 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 3, text := "第二十八条", target := .article 28 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 5, text := "第三十一条", target := .article 31 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第十八条", target := .article 18 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第二十七条", target := .article 27 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第三十条", target := .article 30 }]

/-- 《中华人民共和国农村土地承包法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f135f46016f2104531f1774_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f135f46016f2104531f1774.skeleton to_D_ff8080816f135f46016f2104531f1774 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f135f46016f2104531f1774_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179b09f77092b8e.articles to_D_ff8080816f135f46016f2104531f1774 = true := by decide +kernel

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第七百三十条", target := .article 730 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179b09f77092b8e.articles to_CivilCode = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df6140179b09f77092b8e
