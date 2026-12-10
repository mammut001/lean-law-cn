-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54ab801a0e733bb372ead
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.Law.D_96630961659b4d87a65b7b1c595097fa
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081819ff54ab801a0e733bb372ead

/-! # 最高人民法院关于审理生态环境侵权责任纠纷案件适用法律若干问题的解释：引用其他法律

按目标计一共 9 处。9 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）6 处，都找得到。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百七十一条", target := .article 1171 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百七十二条", target := .article 1172 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百六十九条", target := .article 1169 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百六十八条", target := .article 1168 },
   { fromArticle := 21, fromPara := 2, fromItem := 0, piece := 1, text := "第一千二百三十五条", target := .article 1235 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "第一百七十八条", target := .article 178 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54ab801a0e733bb372ead.articles to_CivilCode = true := by decide +kernel

/-- 引用《中华人民共和国公司法》（`LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07`，2024-07-01 施行的现行文本）1 处，都找得到。 -/
def to_D_ff8081818c9108eb018cb6922f750c07 : List Ref :=
  [{ fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第二十一条", target := .article 21 }]

/-- 《中华人民共和国公司法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818c9108eb018cb6922f750c07_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07.skeleton to_D_ff8081818c9108eb018cb6922f750c07 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818c9108eb018cb6922f750c07_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54ab801a0e733bb372ead.articles to_D_ff8081818c9108eb018cb6922f750c07 = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）1 处，都找得到。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "第五十九条", target := .article 59 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54ab801a0e733bb372ead.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 引用《中华人民共和国生态环境法典》（`LeanLawCn.Corpus.Law.D_96630961659b4d87a65b7b1c595097fa`，2026-08-15 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_96630961659b4d87a65b7b1c595097fa : List Ref :=
  [{ fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零六十七条", target := .article 1067 }]

/-- 《中华人民共和国生态环境法典》现行文本里，这些目标都找得到。 -/
theorem to_D_96630961659b4d87a65b7b1c595097fa_found : unresolved LeanLawCn.Corpus.Law.D_96630961659b4d87a65b7b1c595097fa.skeleton to_D_96630961659b4d87a65b7b1c595097fa = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_96630961659b4d87a65b7b1c595097fa_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54ab801a0e733bb372ead.articles to_D_96630961659b4d87a65b7b1c595097fa = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081819ff54ab801a0e733bb372ead
