-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff808181927f09310192c2f4cd777281
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7670606ef

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff808181927f09310192c2f4cd777281

/-! # 中华人民共和国消费者权益保护法实施条例：引用其他法律

按目标计一共 6 处。6 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国消费者权益保护法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7670606ef`，2014-03-15 施行的现行文本）6 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf7670606ef : List Ref :=
  [{ fromArticle := 8, fromPara := 2, fromItem := 0, piece := 1, text := "第十九条", target := .article 19 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第二十六条", target := .article 26 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "第二十五条", target := .article 25 },
   { fromArticle := 49, fromPara := 1, fromItem := 0, piece := 1, text := "第五十五条第一款", target := .para 55 1 },
   { fromArticle := 49, fromPara := 2, fromItem := 0, piece := 1, text := "第五十五条第一款", target := .para 55 1 },
   { fromArticle := 50, fromPara := 3, fromItem := 0, piece := 1, text := "第五十六条", target := .article 56 }]

/-- 《中华人民共和国消费者权益保护法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf7670606ef_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7670606ef.skeleton to_D_2c909fdd678bf17901678bf7670606ef = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf7670606ef_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff808181927f09310192c2f4cd777281.articles to_D_2c909fdd678bf17901678bf7670606ef = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff808181927f09310192c2f4cd777281
