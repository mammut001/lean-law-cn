-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc787db10da4
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf63c7c0343

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffc787db10da4

/-! # 最高人民法院关于审理企业破产案件指定管理人的规定：引用其他法律

按目标计一共 8 处。8 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国企业破产法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf63c7c0343`，2007-06-01 施行的现行文本）8 处，都找得到。其中 8 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_2c909fdd678bf17901678bf63c7c0343 : List Ref :=
  [{ fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第二十四条第三款第四项", target := .item 24 3 4 },
   { fromArticle := 14, fromPara := 2, fromItem := 0, piece := 1, text := "第二十四条第三款", target := .para 24 3 },
   { fromArticle := 18, fromPara := 1, fromItem := 2, piece := 1, text := "第一百三十三条", target := .article 133 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "第二十四条第三款第三项", target := .item 24 3 3 },
   { fromArticle := 24, fromPara := 1, fromItem := 0, piece := 1, text := "第二十四条第三款第三项", target := .item 24 3 3 },
   { fromArticle := 29, fromPara := 2, fromItem := 0, piece := 1, text := "第一百二十二条", target := .article 122 },
   { fromArticle := 31, fromPara := 1, fromItem := 0, piece := 1, text := "第二十二条第二款", target := .para 22 2 },
   { fromArticle := 39, fromPara := 1, fromItem := 0, piece := 1, text := "第一百三十条", target := .article 130 }]

/-- 《中华人民共和国企业破产法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf63c7c0343_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf63c7c0343.skeleton to_D_2c909fdd678bf17901678bf63c7c0343 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf63c7c0343_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc787db10da4.articles to_D_2c909fdd678bf17901678bf63c7c0343 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffc787db10da4
