-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d7e56efb41b3
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f217645451b35
import LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80818181cdd7a70181d7e56efb41b3

/-! # 最高人民法院关于适用《中华人民共和国反不正当竞争法》若干问题的解释：引用其他法律

按目标计一共 41 处。41 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国反不正当竞争法》（`LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437`，2025-10-15 施行的现行文本）26 处，都找得到。其中 26 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808181971552b40197b1016efc5437 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第二章", target := .chapter 1 2 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 3, text := "第二条", target := .article 2 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第二条", target := .article 2 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第二条", target := .article 2 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第六条", target := .article 6 },
   { fromArticle := 4, fromPara := 2, fromItem := 0, piece := 1, text := "第六条", target := .article 6 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第六条", target := .article 6 },
   { fromArticle := 5, fromPara := 2, fromItem := 0, piece := 2, text := "第六条", target := .article 6 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第六条", target := .article 6 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第六条", target := .article 6 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 5, text := "第六条", target := .article 6 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第六条", target := .article 6 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第六条", target := .article 6 },
   { fromArticle := 12, fromPara := 2, fromItem := 0, piece := 1, text := "第六条", target := .article 6 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第六条", target := .article 6 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 3, text := "第六条", target := .article 6 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第八条第一款", target := .para 8 1 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第八条第一款", target := .para 8 1 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "第八条第一款", target := .para 8 1 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "第十一条", target := .article 11 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "第十一条", target := .article 11 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "第二条", target := .article 2 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 3, text := "第八条", target := .article 8 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 5, text := "第十一条", target := .article 11 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 7, text := "第十二条", target := .article 12 },
   { fromArticle := 25, fromPara := 1, fromItem := 0, piece := 1, text := "第六条", target := .article 6 }]

/-- 《中华人民共和国反不正当竞争法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181971552b40197b1016efc5437_found : unresolved LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437.skeleton to_D_ff808181971552b40197b1016efc5437 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181971552b40197b1016efc5437_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d7e56efb41b3.articles to_D_ff808181971552b40197b1016efc5437 = true := by decide +kernel

/-- 引用《中华人民共和国反不正当竞争法》（`LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437`，2025-10-15 施行的现行文本）13 处，都找不到。其中 13 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808181971552b40197b1016efc5437_missing : List Ref :=
  [{ fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第六条第一项", target := .itemOfArticle 6 1 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第六条第二项", target := .itemOfArticle 6 2 },
   { fromArticle := 9, fromPara := 2, fromItem := 0, piece := 1, text := "第六条第二项", target := .itemOfArticle 6 2 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第六条第二项、第三项", target := .itemOfArticle 6 2 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第六条第二项、第三项", target := .itemOfArticle 6 3 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第六条第四项", target := .itemOfArticle 6 4 },
   { fromArticle := 13, fromPara := 1, fromItem := 1, piece := 1, text := "第六条第一项、第二项、第三项", target := .itemOfArticle 6 1 },
   { fromArticle := 13, fromPara := 1, fromItem := 1, piece := 1, text := "第六条第一项、第二项、第三项", target := .itemOfArticle 6 2 },
   { fromArticle := 13, fromPara := 1, fromItem := 1, piece := 1, text := "第六条第一项、第二项、第三项", target := .itemOfArticle 6 3 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "第十二条第二款第一项", target := .item 12 2 1 },
   { fromArticle := 21, fromPara := 2, fromItem := 0, piece := 1, text := "第十二条第二款第一项", target := .item 12 2 1 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第十二条第二款第二项", target := .item 12 2 2 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 9, text := "第十七条第四款", target := .para 17 4 }]

/-- 《中华人民共和国反不正当竞争法》现行文本里，这些目标都找不到。 -/
theorem to_D_ff808181971552b40197b1016efc5437_missing_none : noneResolve LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437.skeleton to_D_ff808181971552b40197b1016efc5437_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181971552b40197b1016efc5437_missing_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d7e56efb41b3.articles to_D_ff808181971552b40197b1016efc5437_missing = true := by decide +kernel

/-- 引用《中华人民共和国商标法》（`LeanLawCn.Corpus.Law.D_ff8080816f135f46016f217645451b35`，2019-11-01 施行的现行文本）1 处，都找得到。 -/
def to_D_ff8080816f135f46016f217645451b35 : List Ref :=
  [{ fromArticle := 7, fromPara := 1, fromItem := 0, piece := 3, text := "第十条第一款", target := .para 10 1 }]

/-- 《中华人民共和国商标法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f135f46016f217645451b35_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f135f46016f217645451b35.skeleton to_D_ff8080816f135f46016f217645451b35 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f135f46016f217645451b35_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d7e56efb41b3.articles to_D_ff8080816f135f46016f217645451b35 = true := by decide +kernel

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）1 处，都找得到。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百六十九条第一款", target := .para 1169 1 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d7e56efb41b3.articles to_CivilCode = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80818181cdd7a70181d7e56efb41b3
