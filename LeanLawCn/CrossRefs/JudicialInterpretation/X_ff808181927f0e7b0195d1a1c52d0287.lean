-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181927f0e7b0195d1a1c52d0287
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7670606ef

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181927f0e7b0195d1a1c52d0287

/-! # 最高人民法院关于审理预付式消费民事纠纷案件适用法律若干问题的解释：引用其他法律

按目标计一共 6 处。6 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）5 处，都找得到。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第五百一十条", target := .article 510 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 3, text := "第五百一十一条", target := .article 511 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 3, text := "第四百九十七条", target := .article 497 },
   { fromArticle := 15, fromPara := 2, fromItem := 0, piece := 1, text := "第一百五十七条", target := .article 157 },
   { fromArticle := 15, fromPara := 2, fromItem := 0, piece := 3, text := "第五百六十六条", target := .article 566 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181927f0e7b0195d1a1c52d0287.articles to_CivilCode = true := by decide +kernel

/-- 引用《中华人民共和国消费者权益保护法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7670606ef`，2014-03-15 施行的现行文本）1 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf7670606ef : List Ref :=
  [{ fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第二十六条", target := .article 26 }]

/-- 《中华人民共和国消费者权益保护法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf7670606ef_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7670606ef.skeleton to_D_2c909fdd678bf17901678bf7670606ef = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf7670606ef_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181927f0e7b0195d1a1c52d0287.articles to_D_2c909fdd678bf17901678bf7670606ef = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181927f0e7b0195d1a1c52d0287
