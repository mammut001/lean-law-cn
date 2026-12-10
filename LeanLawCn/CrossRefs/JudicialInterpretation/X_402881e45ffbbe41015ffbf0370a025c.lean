-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbf0370a025c
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf63c7c0343

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffbf0370a025c

/-! # 最高人民法院关于适用《中华人民共和国企业破产法》若干问题的规定（一）：引用其他法律

按目标计一共 3 处。3 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国企业破产法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf63c7c0343`，2007-06-01 施行的现行文本）3 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf63c7c0343 : List Ref :=
  [{ fromArticle := 7, fromPara := 2, fromItem := 0, piece := 1, text := "第十条", target := .article 10 },
   { fromArticle := 7, fromPara := 3, fromItem := 0, piece := 1, text := "第十条", target := .article 10 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第四十三条", target := .article 43 }]

/-- 《中华人民共和国企业破产法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf63c7c0343_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf63c7c0343.skeleton to_D_2c909fdd678bf17901678bf63c7c0343 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf63c7c0343_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbf0370a025c.articles to_D_2c909fdd678bf17901678bf63c7c0343 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffbf0370a025c
