-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54a6401a0cd3190f26165
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.Law.D_96630961659b4d87a65b7b1c595097fa

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081819ff54a6401a0cd3190f26165

/-! # 最高人民法院关于适用《中华人民共和国生态环境法典》时间效力的若干规定：引用其他法律

按目标计一共 12 处。12 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国生态环境法典》（`LeanLawCn.Corpus.Law.D_96630961659b4d87a65b7b1c595097fa`，2026-08-15 施行的现行文本）10 处，都找得到。其中 10 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_96630961659b4d87a65b7b1c595097fa : List Ref :=
  [{ fromArticle := 4, fromPara := 2, fromItem := 1, piece := 1, text := "第一千零六十六条第一款", target := .para 1066 1 },
   { fromArticle := 4, fromPara := 2, fromItem := 2, piece := 1, text := "第一千零六十七条", target := .article 1067 },
   { fromArticle := 4, fromPara := 2, fromItem := 3, piece := 1, text := "第一千零六十八条第一款", target := .para 1068 1 },
   { fromArticle := 4, fromPara := 2, fromItem := 4, piece := 1, text := "第一千零六十八条第二款", target := .para 1068 2 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 3, text := "第一千零五十四条第二款", target := .para 1054 2 },
   { fromArticle := 5, fromPara := 2, fromItem := 0, piece := 3, text := "第一千零五十四条第二款", target := .para 1054 2 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零八十一条", target := .article 1081 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零七十九条", target := .article 1079 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零五十七条", target := .article 1057 },
   { fromArticle := 11, fromPara := 2, fromItem := 0, piece := 1, text := "第一千零五十六条第二款", target := .para 1056 2 }]

/-- 《中华人民共和国生态环境法典》现行文本里，这些目标都找得到。 -/
theorem to_D_96630961659b4d87a65b7b1c595097fa_found : unresolved LeanLawCn.Corpus.Law.D_96630961659b4d87a65b7b1c595097fa.skeleton to_D_96630961659b4d87a65b7b1c595097fa = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_96630961659b4d87a65b7b1c595097fa_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54a6401a0cd3190f26165.articles to_D_96630961659b4d87a65b7b1c595097fa = true := by decide +kernel

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）2 处，都找得到。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第一百八十八条", target := .article 188 },
   { fromArticle := 5, fromPara := 2, fromItem := 0, piece := 1, text := "第一百八十八条", target := .article 188 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54a6401a0cd3190f26165.articles to_CivilCode = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081819ff54a6401a0cd3190f26165
