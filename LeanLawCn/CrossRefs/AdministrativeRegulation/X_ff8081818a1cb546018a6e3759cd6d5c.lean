-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081818a1cb546018a6e3759cd6d5c
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf8867e0ad7

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8081818a1cb546018a6e3759cd6d5c

/-! # 中华人民共和国母婴保健法实施办法：引用其他法律

按目标计一共 3 处。3 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国母婴保健法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf8867e0ad7`，2017-11-05 施行的现行文本）3 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf8867e0ad7 : List Ref :=
  [{ fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第七条", target := .article 7 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第十一条", target := .article 11 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "第十八条", target := .article 18 }]

/-- 《中华人民共和国母婴保健法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf8867e0ad7_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf8867e0ad7.skeleton to_D_2c909fdd678bf17901678bf8867e0ad7 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf8867e0ad7_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081818a1cb546018a6e3759cd6d5c.articles to_D_2c909fdd678bf17901678bf8867e0ad7 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8081818a1cb546018a6e3759cd6d5c
