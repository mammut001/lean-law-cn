-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819c0d2ddb019c2283c18778f7
import LeanLawCn.Corpus.Law.D_f3f7217464834db5b5d4f563f40c6dec
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.Corpus.Law.D_ff808181927b2d1a01930c4a79406d06

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081819c0d2ddb019c2283c18778f7

/-! # 最高人民法院关于审理矿产资源纠纷案件适用法律若干问题的解释：引用其他法律

按目标计一共 6 处。6 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国矿产资源法》（`LeanLawCn.Corpus.Law.D_ff808181927b2d1a01930c4a79406d06`，2025-07-01 施行的现行文本）2 处，都找得到。 -/
def to_D_ff808181927b2d1a01930c4a79406d06 : List Ref :=
  [{ fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第四条第二款", target := .para 4 2 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第三十二条", target := .article 32 }]

/-- 《中华人民共和国矿产资源法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181927b2d1a01930c4a79406d06_found : unresolved LeanLawCn.Corpus.Law.D_ff808181927b2d1a01930c4a79406d06.skeleton to_D_ff808181927b2d1a01930c4a79406d06 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181927b2d1a01930c4a79406d06_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819c0d2ddb019c2283c18778f7.articles to_D_ff808181927b2d1a01930c4a79406d06 = true := by decide +kernel

/-- 引用《中华人民共和国国家公园法》（`LeanLawCn.Corpus.Law.D_f3f7217464834db5b5d4f563f40c6dec`，2026-01-01 施行的现行文本）2 处，都找得到。 -/
def to_D_f3f7217464834db5b5d4f563f40c6dec : List Ref :=
  [{ fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第二十七条", target := .article 27 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 3, text := "第二十八条", target := .article 28 }]

/-- 《中华人民共和国国家公园法》现行文本里，这些目标都找得到。 -/
theorem to_D_f3f7217464834db5b5d4f563f40c6dec_found : unresolved LeanLawCn.Corpus.Law.D_f3f7217464834db5b5d4f563f40c6dec.skeleton to_D_f3f7217464834db5b5d4f563f40c6dec = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_f3f7217464834db5b5d4f563f40c6dec_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819c0d2ddb019c2283c18778f7.articles to_D_f3f7217464834db5b5d4f563f40c6dec = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）2 处，都找得到。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零七条", target := .article 207 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 3, text := "第二百零八条", target := .article 208 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819c0d2ddb019c2283c18778f7.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081819c0d2ddb019c2283c18778f7
