-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc2f598706ad
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffc2f598706ad

/-! # 最高人民法院关于国家赔偿案件立案工作的规定：引用其他法律

按目标计一共 13 处。13 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国国家赔偿法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f`，2013-01-01 施行的现行文本）13 处，都找得到。其中 13 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_2c909fdd678bf17901678bf74c26069f : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第十七条", target := .article 17 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 3, text := "第十八条", target := .article 18 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 5, text := "第二十一条", target := .article 21 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 7, text := "第三十八条", target := .article 38 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第二十四条", target := .article 24 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 3, text := "第二十五条", target := .article 25 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第十二条", target := .article 12 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第二十四条", target := .article 24 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第二十四条", target := .article 24 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第二十五条", target := .article 25 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第二十五条", target := .article 25 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第二十四条", target := .article 24 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 3, text := "第二十五条", target := .article 25 }]

/-- 《中华人民共和国国家赔偿法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf74c26069f_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f.skeleton to_D_2c909fdd678bf17901678bf74c26069f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf74c26069f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc2f598706ad.articles to_D_2c909fdd678bf17901678bf74c26069f = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffc2f598706ad
