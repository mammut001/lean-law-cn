-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d07c50177cda5e1bd54ae
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f
import LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808081777d07c50177cda5e1bd54ae

/-! # 最高人民法院关于审理专利授权确权行政案件适用法律若干问题的规定（一）：引用其他法律

按目标计一共 18 处。18 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国专利法》（`LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547`，2021-06-01 施行的现行文本）16 处，都找得到。其中 16 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808081752b7d430175e4651cbd1547 : List Ref :=
  [{ fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第二十六条第三款", target := .para 26 3 },
   { fromArticle := 6, fromPara := 2, fromItem := 0, piece := 3, text := "第二十六条第四款", target := .para 26 4 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第二十六条第四款", target := .para 26 4 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第二十六条第四款", target := .para 26 4 },
   { fromArticle := 9, fromPara := 2, fromItem := 0, piece := 3, text := "第二十六条第三款", target := .para 26 3 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第二十二条第三款", target := .para 22 3 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 3, text := "第二十六条第三款", target := .para 26 3 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第二十七条第二款", target := .para 27 2 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第二十三条", target := .article 23 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第二十三条第一款", target := .para 23 1 },
   { fromArticle := 17, fromPara := 2, fromItem := 0, piece := 3, text := "第二十三条第二款", target := .para 23 2 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "第九条", target := .article 9 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "第二十三条第一款", target := .para 23 1 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "第二十三条第二款", target := .para 23 2 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第二十三条第三款", target := .para 23 3 },
   { fromArticle := 24, fromPara := 1, fromItem := 2, piece := 1, text := "第三十一条第二款", target := .para 31 2 }]

/-- 《中华人民共和国专利法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808081752b7d430175e4651cbd1547_found : unresolved LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547.skeleton to_D_ff808081752b7d430175e4651cbd1547 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808081752b7d430175e4651cbd1547_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d07c50177cda5e1bd54ae.articles to_D_ff808081752b7d430175e4651cbd1547 = true := by decide +kernel

/-- 引用《中华人民共和国行政诉讼法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f`，2017-07-01 施行的现行文本）2 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf858550a0f : List Ref :=
  [{ fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "第七十条第三项", target := .itemOfArticle 70 3 },
   { fromArticle := 24, fromPara := 1, fromItem := 0, piece := 1, text := "第七十条", target := .article 70 }]

/-- 《中华人民共和国行政诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.skeleton to_D_2c909fdd678bf17901678bf858550a0f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d07c50177cda5e1bd54ae.articles to_D_2c909fdd678bf17901678bf858550a0f = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808081777d07c50177cda5e1bd54ae
