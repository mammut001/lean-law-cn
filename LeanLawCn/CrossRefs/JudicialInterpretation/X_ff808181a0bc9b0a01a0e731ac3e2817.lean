-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0e731ac3e2817
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181a0bc9b0a01a0e731ac3e2817

/-! # 最高人民法院关于审理森林资源民事纠纷案件适用法律若干问题的解释：引用其他法律

按目标计一共 7 处。7 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）5 处，都找得到。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第二百三十四条", target := .article 234 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第三百一十一条", target := .article 311 },
   { fromArticle := 13, fromPara := 1, fromItem := 1, piece := 1, text := "第一百五十三条", target := .article 153 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第一千二百三十四条", target := .article 1234 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "第一千二百三十五条", target := .article 1235 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0e731ac3e2817.articles to_CivilCode = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）2 处，都找得到。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 15, fromPara := 2, fromItem := 0, piece := 1, text := "第二百零七条", target := .article 207 },
   { fromArticle := 15, fromPara := 2, fromItem := 0, piece := 3, text := "第二百零八条", target := .article 208 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181a0bc9b0a01a0e731ac3e2817.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181a0bc9b0a01a0e731ac3e2817
