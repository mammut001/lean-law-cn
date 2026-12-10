-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4086afae03c1
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf6ab3604e7

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f4086afae03c1

/-! # 中华人民共和国进出境动植物检疫法实施条例：引用其他法律

按目标计一共 5 处。5 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国进出境动植物检疫法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf6ab3604e7`，2009-08-27 施行的现行文本）5 处，都找得到。其中 5 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_2c909fdd678bf17901678bf6ab3604e7 : List Ref :=
  [{ fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第五条第一款", target := .para 5 1 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第五条第一款", target := .para 5 1 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第十一条", target := .article 11 },
   { fromArticle := 43, fromPara := 3, fromItem := 0, piece := 1, text := "第二十九条", target := .article 29 },
   { fromArticle := 47, fromPara := 1, fromItem := 0, piece := 1, text := "第十八条", target := .article 18 }]

/-- 《中华人民共和国进出境动植物检疫法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf6ab3604e7_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf6ab3604e7.skeleton to_D_2c909fdd678bf17901678bf6ab3604e7 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf6ab3604e7_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4086afae03c1.articles to_D_2c909fdd678bf17901678bf6ab3604e7 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f4086afae03c1
