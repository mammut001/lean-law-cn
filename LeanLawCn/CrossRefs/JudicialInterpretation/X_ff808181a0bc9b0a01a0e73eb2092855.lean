-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0e73eb2092855
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177ccd29d894ded
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070
import LeanLawCn.Corpus.Law.D_96630961659b4d87a65b7b1c595097fa
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181a0bc9b0a01a0e73eb2092855

/-! # 最高人民法院关于生态环境侵权民事诉讼证据的若干规定：引用其他法律

按目标计一共 6 处。6 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国生态环境法典》（`LeanLawCn.Corpus.Law.D_96630961659b4d87a65b7b1c595097fa`，2026-08-15 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_96630961659b4d87a65b7b1c595097fa : List Ref :=
  [{ fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零八十一条", target := .article 1081 }]

/-- 《中华人民共和国生态环境法典》现行文本里，这些目标都找得到。 -/
theorem to_D_96630961659b4d87a65b7b1c595097fa_found : unresolved LeanLawCn.Corpus.Law.D_96630961659b4d87a65b7b1c595097fa.skeleton to_D_96630961659b4d87a65b7b1c595097fa = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_96630961659b4d87a65b7b1c595097fa_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0e73eb2092855.articles to_D_96630961659b4d87a65b7b1c595097fa = true := by decide +kernel

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）1 处，都找得到。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第一千二百三十五条", target := .article 1235 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0e73eb2092855.articles to_CivilCode = true := by decide +kernel

/-- 引用《最高人民法院关于适用《中华人民共和国民事诉讼法》的解释》（`LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070`，2022-04-10 施行的现行文本）2 处，都找得到。 -/
def to_D_ff80818181cdceb30181d801c31c4070 : List Ref :=
  [{ fromArticle := 10, fromPara := 2, fromItem := 0, piece := 2, text := "《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》第九十四条", target := .article 94 },
   { fromArticle := 26, fromPara := 1, fromItem := 0, piece := 1, text := "《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》第一百一十二条", target := .article 112 }]

/-- 《最高人民法院关于适用《中华人民共和国民事诉讼法》的解释》现行文本里，这些目标都找得到。 -/
theorem to_D_ff80818181cdceb30181d801c31c4070_found : unresolved LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070.skeleton to_D_ff80818181cdceb30181d801c31c4070 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff80818181cdceb30181d801c31c4070_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0e73eb2092855.articles to_D_ff80818181cdceb30181d801c31c4070 = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）1 处，都找得到。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十四条", target := .article 114 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0e73eb2092855.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 引用《最高人民法院关于民事诉讼证据的若干规定》（`LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177ccd29d894ded`，2020-05-01 施行的现行文本）1 处，都找得到。 -/
def to_D_ff808081777d0c940177ccd29d894ded : List Ref :=
  [{ fromArticle := 29, fromPara := 1, fromItem := 0, piece := 1, text := "《最高人民法院关于民事诉讼证据的若干规定》第四十七条第一款第三项", target := .item 47 1 3 }]

/-- 《最高人民法院关于民事诉讼证据的若干规定》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808081777d0c940177ccd29d894ded_found : unresolved LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177ccd29d894ded.skeleton to_D_ff808081777d0c940177ccd29d894ded = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808081777d0c940177ccd29d894ded_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0e73eb2092855.articles to_D_ff808081777d0c940177ccd29d894ded = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181a0bc9b0a01a0e73eb2092855
