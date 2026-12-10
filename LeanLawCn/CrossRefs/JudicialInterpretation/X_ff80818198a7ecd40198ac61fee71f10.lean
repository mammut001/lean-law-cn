-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818198a7ecd40198ac61fee71f10
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818179f5d2480179fa3b2d930427
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80818198a7ecd40198ac61fee71f10

/-! # 最高人民法院关于审理执行异议之诉案件适用法律问题的解释：引用其他法律

按目标计一共 5 处。5 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）2 处，都找得到。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第二百三十八条", target := .article 238 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第二百三十八条", target := .article 238 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818198a7ecd40198ac61fee71f10.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 引用《最高人民法院关于人民法院办理执行异议和复议案件若干问题的规定》（`LeanLawCn.Corpus.JudicialInterpretation.D_ff80818179f5d2480179fa3b2d930427`，2021-01-01 施行的现行文本）1 处，都找得到。 -/
def to_D_ff80818179f5d2480179fa3b2d930427 : List Ref :=
  [{ fromArticle := 1, fromPara := 2, fromItem := 0, piece := 1, text := "《最高人民法院关于人民法院办理执行异议和复议案件若干问题的规定》第六条", target := .article 6 }]

/-- 《最高人民法院关于人民法院办理执行异议和复议案件若干问题的规定》现行文本里，这些目标都找得到。 -/
theorem to_D_ff80818179f5d2480179fa3b2d930427_found : unresolved LeanLawCn.Corpus.JudicialInterpretation.D_ff80818179f5d2480179fa3b2d930427.skeleton to_D_ff80818179f5d2480179fa3b2d930427 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff80818179f5d2480179fa3b2d930427_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818198a7ecd40198ac61fee71f10.articles to_D_ff80818179f5d2480179fa3b2d930427 = true := by decide +kernel

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）2 处，都找得到。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第二百三十四条", target := .article 234 },
   { fromArticle := 17, fromPara := 1, fromItem := 1, piece := 1, text := "第八百零七条", target := .article 807 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818198a7ecd40198ac61fee71f10.articles to_CivilCode = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80818198a7ecd40198ac61fee71f10
