-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc3ed60e07e0
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffc3ed60e07e0

/-! # 最高人民法院关于行政诉讼证据若干问题的规定：引用其他法律

按目标计一共 18 处。18 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国行政诉讼法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f`，2017-07-01 施行的现行文本）9 处，都找得到。其中 9 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_2c909fdd678bf17901678bf858550a0f : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第三十二条", target := .article 32 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 3, text := "第四十三条", target := .article 43 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第三十三条", target := .article 33 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第三十四条第一款", target := .para 34 1 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第三十四条第二款", target := .para 34 2 },
   { fromArticle := 27, fromPara := 1, fromItem := 0, piece := 1, text := "第三十六条", target := .article 36 },
   { fromArticle := 28, fromPara := 1, fromItem := 0, piece := 1, text := "第三十六条", target := .article 36 },
   { fromArticle := 76, fromPara := 1, fromItem := 0, piece := 1, text := "第四十九条第一款第（二）项", target := .item 49 1 2 },
   { fromArticle := 77, fromPara := 1, fromItem := 0, piece := 1, text := "第四十九条第一款第（三）项、第（五）项或者第（六）项", target := .item 49 1 3 }]

/-- 《中华人民共和国行政诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.skeleton to_D_2c909fdd678bf17901678bf858550a0f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc3ed60e07e0.articles to_D_2c909fdd678bf17901678bf858550a0f = true := by decide +kernel

/-- 引用《中华人民共和国行政诉讼法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f`，2017-07-01 施行的现行文本）9 处，都找不到。其中 9 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_2c909fdd678bf17901678bf858550a0f_missing : List Ref :=
  [{ fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第三十一条第一款第（一）项", target := .item 31 1 1 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第三十一条第一款第（二）项", target := .item 31 1 2 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第三十一条第一款第（三）项", target := .item 31 1 3 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第三十一条第一款第（四）项", target := .item 31 1 4 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第三十一条第一款第（六）项", target := .item 31 1 6 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第三十一条第一款第（七）项", target := .item 31 1 7 },
   { fromArticle := 77, fromPara := 1, fromItem := 0, piece := 1, text := "第四十九条第一款第（三）项、第（五）项或者第（六）项", target := .item 49 1 5 },
   { fromArticle := 77, fromPara := 1, fromItem := 0, piece := 1, text := "第四十九条第一款第（三）项、第（五）项或者第（六）项", target := .item 49 1 6 },
   { fromArticle := 78, fromPara := 1, fromItem := 0, piece := 1, text := "第四十九条第一款第（五）项", target := .item 49 1 5 }]

/-- 《中华人民共和国行政诉讼法》现行文本里，这些目标都找不到。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_missing_none : noneResolve LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.skeleton to_D_2c909fdd678bf17901678bf858550a0f_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_missing_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc3ed60e07e0.articles to_D_2c909fdd678bf17901678bf858550a0f_missing = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffc3ed60e07e0
