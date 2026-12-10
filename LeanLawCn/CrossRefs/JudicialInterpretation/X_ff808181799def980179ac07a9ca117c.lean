-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179ac07a9ca117c
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799def980179ac07a9ca117c

/-! # 最高人民法院关于适用《中华人民共和国公司法》若干问题的规定（三）：引用其他法律

按目标计一共 6 处。6 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）3 处，都找得到。其中 3 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第三百一十一条", target := .article 311 },
   { fromArticle := 25, fromPara := 1, fromItem := 0, piece := 1, text := "第三百一十一条", target := .article 311 },
   { fromArticle := 27, fromPara := 1, fromItem := 0, piece := 1, text := "第三百一十一条", target := .article 311 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179ac07a9ca117c.articles to_CivilCode = true := by decide +kernel

/-- 引用《中华人民共和国公司法》（`LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07`，2024-07-01 施行的现行文本）3 处，都找得到。其中 3 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818c9108eb018cb6922f750c07 : List Ref :=
  [{ fromArticle := 13, fromPara := 4, fromItem := 0, piece := 5, text := "第一百四十七条第一款", target := .para 147 1 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "第三十一条", target := .article 31 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 3, text := "第三十二条", target := .article 32 }]

/-- 《中华人民共和国公司法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818c9108eb018cb6922f750c07_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07.skeleton to_D_ff8081818c9108eb018cb6922f750c07 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818c9108eb018cb6922f750c07_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179ac07a9ca117c.articles to_D_ff8081818c9108eb018cb6922f750c07 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799def980179ac07a9ca117c
