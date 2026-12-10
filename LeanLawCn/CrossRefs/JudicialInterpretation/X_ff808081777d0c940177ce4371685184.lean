-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177ce4371685184
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808081777d0c940177ce4371685184

/-! # 最高人民法院关于行政申请再审案件立案程序的规定：引用其他法律

按目标计一共 7 处。6 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

没写成定理的：数据库现行文件里没有这个名字 1 处。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国行政诉讼法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f`，2017-07-01 施行的现行文本）6 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf858550a0f : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 3, piece := 1, text := "第九十条", target := .article 90 },
   { fromArticle := 1, fromPara := 1, fromItem := 4, piece := 1, text := "第九十一条", target := .article 91 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第九十一条第二项、第三项、第七项、第八项", target := .itemOfArticle 91 2 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第九十一条第二项、第三项、第七项、第八项", target := .itemOfArticle 91 3 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第九十一条第二项、第三项、第七项、第八项", target := .itemOfArticle 91 7 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第九十一条第二项、第三项、第七项、第八项", target := .itemOfArticle 91 8 }]

/-- 《中华人民共和国行政诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.skeleton to_D_2c909fdd678bf17901678bf858550a0f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177ce4371685184.articles to_D_2c909fdd678bf17901678bf858550a0f = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808081777d0c940177ce4371685184
