-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d2930fd1225a
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e32b94d7de6
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80818181cdd7a70181d2930fd1225a

/-! # 最高人民法院关于审理证券市场虚假陈述侵权民事赔偿案件的若干规定：引用其他法律

按目标计一共 11 处。11 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十二条", target := .article 122 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d2930fd1225a.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 引用《中华人民共和国证券法》（`LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e32b94d7de6`，2020-03-01 施行的现行文本）8 处，都找得到。 -/
def to_D_ff80808171e9e18101727e32b94d7de6 : List Ref :=
  [{ fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第八十五条", target := .article 85 },
   { fromArticle := 5, fromPara := 2, fromItem := 0, piece := 1, text := "第五十三条", target := .article 53 },
   { fromArticle := 10, fromPara := 1, fromItem := 1, piece := 1, text := "第八十条第二款", target := .para 80 2 },
   { fromArticle := 10, fromPara := 1, fromItem := 1, piece := 3, text := "第八十一条第二款", target := .para 81 2 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第八十五条", target := .article 85 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 3, text := "第一百六十三条", target := .article 163 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第八十二条第四款", target := .para 82 4 },
   { fromArticle := 33, fromPara := 3, fromItem := 0, piece := 1, text := "第九十五条第三款", target := .para 95 3 }]

/-- 《中华人民共和国证券法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff80808171e9e18101727e32b94d7de6_found : unresolved LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e32b94d7de6.skeleton to_D_ff80808171e9e18101727e32b94d7de6 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff80808171e9e18101727e32b94d7de6_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d2930fd1225a.articles to_D_ff80808171e9e18101727e32b94d7de6 = true := by decide +kernel

/-- 引用《中华人民共和国公司法》（`LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07`，2024-07-01 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818c9108eb018cb6922f750c07 : List Ref :=
  [{ fromArticle := 5, fromPara := 2, fromItem := 0, piece := 3, text := "第一百五十二条", target := .article 152 }]

/-- 《中华人民共和国公司法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818c9108eb018cb6922f750c07_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07.skeleton to_D_ff8081818c9108eb018cb6922f750c07 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818c9108eb018cb6922f750c07_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d2930fd1225a.articles to_D_ff8081818c9108eb018cb6922f750c07 = true := by decide +kernel

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）1 处，都找得到。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "第一百七十八条", target := .article 178 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d2930fd1225a.articles to_CivilCode = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80818181cdd7a70181d2930fd1225a
