-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179b095de1617d5
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7670606ef

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df4000179b095de1617d5

/-! # 最高人民法院关于审理旅游纠纷案件适用法律若干问题的规定：引用其他法律

按目标计一共 3 处。3 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国消费者权益保护法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7670606ef`，2014-03-15 施行的现行文本）2 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf7670606ef : List Ref :=
  [{ fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第二十六条", target := .article 26 },
   { fromArticle := 15, fromPara := 2, fromItem := 0, piece := 1, text := "第五十五条第一款", target := .para 55 1 }]

/-- 《中华人民共和国消费者权益保护法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf7670606ef_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7670606ef.skeleton to_D_2c909fdd678bf17901678bf7670606ef = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf7670606ef_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179b095de1617d5.articles to_D_2c909fdd678bf17901678bf7670606ef = true := by decide +kernel

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百六十八条", target := .article 1168 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179b095de1617d5.articles to_CivilCode = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df4000179b095de1617d5
