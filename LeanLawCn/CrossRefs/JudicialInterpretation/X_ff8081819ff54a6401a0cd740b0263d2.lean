-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54a6401a0cd740b0263d2
import LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e32b94d7de6
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.Corpus.Law.D_ff808181802d2853018044c12f9d070c

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081819ff54a6401a0cd740b0263d2

/-! # 最高人民法院、最高人民检察院关于办理内幕交易、泄露内幕信息刑事案件具体应用法律若干问题的解释：引用其他法律

按目标计一共 14 处。14 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国刑法》（`LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92`，2021-03-01 施行的现行文本）9 处，都找得到。 -/
def to_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一百八十条第一款", target := .para 180 1 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第一百八十条第一款", target := .para 180 1 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第一百八十条第一款", target := .para 180 1 },
   { fromArticle := 4, fromPara := 2, fromItem := 0, piece := 1, text := "第一百八十条第一款", target := .para 180 1 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第一百八十条第一款", target := .para 180 1 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第一百八十条第一款", target := .para 180 1 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第一百八十条第一款", target := .para 180 1 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第一百八十条第一款", target := .para 180 1 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 5, text := "第一百八十条第二款", target := .para 180 2 }]

/-- 《中华人民共和国刑法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.skeleton to_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54a6401a0cd740b0263d2.articles to_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 引用《中华人民共和国证券法》（`LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e32b94d7de6`，2020-03-01 施行的现行文本）3 处，都找得到。 -/
def to_D_ff80808171e9e18101727e32b94d7de6 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 1, piece := 1, text := "第五十一条", target := .article 51 },
   { fromArticle := 6, fromPara := 2, fromItem := 0, piece := 1, text := "第八十条第二款", target := .para 80 2 },
   { fromArticle := 6, fromPara := 2, fromItem := 0, piece := 3, text := "第八十一条第二款", target := .para 81 2 }]

/-- 《中华人民共和国证券法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff80808171e9e18101727e32b94d7de6_found : unresolved LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e32b94d7de6.skeleton to_D_ff80808171e9e18101727e32b94d7de6 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff80808171e9e18101727e32b94d7de6_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54a6401a0cd740b0263d2.articles to_D_ff80808171e9e18101727e32b94d7de6 = true := by decide +kernel

/-- 引用《中华人民共和国期货和衍生品法》（`LeanLawCn.Corpus.Law.D_ff808181802d2853018044c12f9d070c`，2022-08-01 施行的现行文本）2 处，都找得到。 -/
def to_D_ff808181802d2853018044c12f9d070c : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 2, piece := 1, text := "第十五条", target := .article 15 },
   { fromArticle := 6, fromPara := 2, fromItem := 0, piece := 5, text := "第十四条第二款", target := .para 14 2 }]

/-- 《中华人民共和国期货和衍生品法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181802d2853018044c12f9d070c_found : unresolved LeanLawCn.Corpus.Law.D_ff808181802d2853018044c12f9d070c.skeleton to_D_ff808181802d2853018044c12f9d070c = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181802d2853018044c12f9d070c_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54a6401a0cd740b0263d2.articles to_D_ff808181802d2853018044c12f9d070c = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081819ff54a6401a0cd740b0263d2
