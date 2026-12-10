-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54ab801a0cd888e265cb4
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0cd86739c573a
import LeanLawCn.Corpus.Law.D_96630961659b4d87a65b7b1c595097fa
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081819ff54ab801a0cd888e265cb4

/-! # 最高人民法院关于审理海洋生态环境损害赔偿案件若干问题的规定：引用其他法律

按目标计一共 5 处。5 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国生态环境法典》（`LeanLawCn.Corpus.Law.D_96630961659b4d87a65b7b1c595097fa`，2026-08-15 施行的现行文本）2 处，都找得到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_96630961659b4d87a65b7b1c595097fa : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零七十四条", target := .article 1074 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零七十四条", target := .article 1074 }]

/-- 《中华人民共和国生态环境法典》现行文本里，这些目标都找得到。 -/
theorem to_D_96630961659b4d87a65b7b1c595097fa_found : unresolved LeanLawCn.Corpus.Law.D_96630961659b4d87a65b7b1c595097fa.skeleton to_D_96630961659b4d87a65b7b1c595097fa = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_96630961659b4d87a65b7b1c595097fa_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54ab801a0cd888e265cb4.articles to_D_96630961659b4d87a65b7b1c595097fa = true := by decide +kernel

/-- 引用《最高人民法院关于审理生态环境民事公益诉讼案件适用法律若干问题的解释》（`LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0cd86739c573a`，2026-08-15 施行的现行文本）2 处，都找得到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808181a0bc9b0a01a0cd86739c573a : List Ref :=
  [{ fromArticle := 5, fromPara := 1, fromItem := 0, piece := 3, text := "《最高人民法院关于审理生态环境民事公益诉讼案件适用法律若干问题的解释》第二十八条", target := .article 28 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "《最高人民法院关于审理生态环境民事公益诉讼案件适用法律若干问题的解释》第二十五条", target := .article 25 }]

/-- 《最高人民法院关于审理生态环境民事公益诉讼案件适用法律若干问题的解释》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181a0bc9b0a01a0cd86739c573a_found : unresolved LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0cd86739c573a.skeleton to_D_ff808181a0bc9b0a01a0cd86739c573a = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181a0bc9b0a01a0cd86739c573a_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54ab801a0cd888e265cb4.articles to_D_ff808181a0bc9b0a01a0cd86739c573a = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）1 处，都找得到。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 5, fromPara := 2, fromItem := 0, piece := 1, text := "第五十五条第一款", target := .para 55 1 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819ff54ab801a0cd888e265cb4.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081819ff54ab801a0cd888e265cb4
