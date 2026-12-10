-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d7efd910420a
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80818181cdd7a70181d7efd910420a

/-! # 最高人民法院关于审理行政赔偿案件若干问题的规定：引用其他法律

按目标计一共 10 处。10 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国国家赔偿法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f`，2013-01-01 施行的现行文本）7 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf74c26069f : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第三条", target := .article 3 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 3, text := "第四条", target := .article 4 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 5, text := "第二条", target := .article 2 },
   { fromArticle := 26, fromPara := 1, fromItem := 0, piece := 1, text := "第三十五条", target := .article 35 },
   { fromArticle := 28, fromPara := 1, fromItem := 0, piece := 1, text := "第三十六条第六项", target := .itemOfArticle 36 6 },
   { fromArticle := 29, fromPara := 1, fromItem := 0, piece := 1, text := "第三十六条第八项", target := .itemOfArticle 36 8 },
   { fromArticle := 30, fromPara := 1, fromItem := 0, piece := 1, text := "第三条", target := .article 3 }]

/-- 《中华人民共和国国家赔偿法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf74c26069f_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f.skeleton to_D_2c909fdd678bf17901678bf74c26069f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf74c26069f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d7efd910420a.articles to_D_2c909fdd678bf17901678bf74c26069f = true := by decide +kernel

/-- 引用《中华人民共和国行政诉讼法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f`，2017-07-01 施行的现行文本）3 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf858550a0f : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第一条", target := .article 1 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 3, text := "第十二条第一款第十二项", target := .item 12 1 12 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第九十七条", target := .article 97 }]

/-- 《中华人民共和国行政诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.skeleton to_D_2c909fdd678bf17901678bf858550a0f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d7efd910420a.articles to_D_2c909fdd678bf17901678bf858550a0f = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80818181cdd7a70181d7efd910420a
