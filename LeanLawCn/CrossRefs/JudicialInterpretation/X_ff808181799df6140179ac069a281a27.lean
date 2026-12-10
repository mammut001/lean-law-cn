-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ac069a281a27
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df6140179ac069a281a27

/-! # 最高人民法院关于适用《中华人民共和国公司法》若干问题的规定（二）：引用其他法律

按目标计一共 10 处。10 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国公司法》（`LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07`，2024-07-01 施行的现行文本）6 处，都找得到。其中 6 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818c9108eb018cb6922f750c07 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一百八十二条", target := .article 182 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 3, text := "第一百八十三条", target := .article 183 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 3, text := "第一百八十三条", target := .article 183 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第一百八十五条", target := .article 185 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第二十六条", target := .article 26 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 3, text := "第八十条", target := .article 80 }]

/-- 《中华人民共和国公司法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818c9108eb018cb6922f750c07_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07.skeleton to_D_ff8081818c9108eb018cb6922f750c07 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818c9108eb018cb6922f750c07_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ac069a281a27.articles to_D_ff8081818c9108eb018cb6922f750c07 = true := by decide +kernel

/-- 引用《中华人民共和国公司法》（`LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07`，2024-07-01 施行的现行文本）2 处，都找不到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818c9108eb018cb6922f750c07_missing : List Ref :=
  [{ fromArticle := 23, fromPara := 2, fromItem := 0, piece := 1, text := "第一百五十一条第三款", target := .para 151 3 },
   { fromArticle := 23, fromPara := 3, fromItem := 0, piece := 1, text := "第一百五十一条第三款", target := .para 151 3 }]

/-- 《中华人民共和国公司法》现行文本里，这些目标都找不到。 -/
theorem to_D_ff8081818c9108eb018cb6922f750c07_missing_none : noneResolve LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07.skeleton to_D_ff8081818c9108eb018cb6922f750c07_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818c9108eb018cb6922f750c07_missing_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ac069a281a27.articles to_D_ff8081818c9108eb018cb6922f750c07_missing = true := by decide +kernel

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）2 处，都找得到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第七十条", target := .article 70 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第七十条", target := .article 70 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ac069a281a27.articles to_CivilCode = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df6140179ac069a281a27
