-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b44c019e5e4fde1a4a49
import LeanLawCn.Corpus.JudicialInterpretation.D_2c90e5ba65c68cf70167f29d0e604ec4
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081819e48b44c019e5e4fde1a4a49

/-! # 最高人民法院关于适用行政诉讼起诉期限若干问题的解释：引用其他法律

按目标计一共 8 处。8 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国行政诉讼法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f`，2017-07-01 施行的现行文本）6 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf858550a0f : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第四十九条", target := .article 49 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第四十六条第一款", target := .para 46 1 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第四十八条第一款", target := .para 48 1 },
   { fromArticle := 4, fromPara := 2, fromItem := 0, piece := 1, text := "第四十八条第二款", target := .para 48 2 },
   { fromArticle := 4, fromPara := 3, fromItem := 0, piece := 1, text := "第四十八条", target := .article 48 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第四十八条第一款", target := .para 48 1 }]

/-- 《中华人民共和国行政诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.skeleton to_D_2c909fdd678bf17901678bf858550a0f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b44c019e5e4fde1a4a49.articles to_D_2c909fdd678bf17901678bf858550a0f = true := by decide +kernel

/-- 引用《最高人民法院关于适用《中华人民共和国行政诉讼法》的解释》（`LeanLawCn.Corpus.JudicialInterpretation.D_2c90e5ba65c68cf70167f29d0e604ec4`，2018-02-08 施行的现行文本）2 处，都找得到。 -/
def to_D_2c90e5ba65c68cf70167f29d0e604ec4 : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 3, text := "《最高人民法院关于适用〈中华人民共和国行政诉讼法〉的解释》（以下简称行政诉讼法司法解释）第六十四条第一款", target := .para 64 1 },
   { fromArticle := 6, fromPara := 2, fromItem := 0, piece := 3, text := "第六十四条第一款", target := .para 64 1 }]

/-- 《最高人民法院关于适用《中华人民共和国行政诉讼法》的解释》现行文本里，这些目标都找得到。 -/
theorem to_D_2c90e5ba65c68cf70167f29d0e604ec4_found : unresolved LeanLawCn.Corpus.JudicialInterpretation.D_2c90e5ba65c68cf70167f29d0e604ec4.skeleton to_D_2c90e5ba65c68cf70167f29d0e604ec4 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c90e5ba65c68cf70167f29d0e604ec4_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b44c019e5e4fde1a4a49.articles to_D_2c90e5ba65c68cf70167f29d0e604ec4 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081819e48b44c019e5e4fde1a4a49
