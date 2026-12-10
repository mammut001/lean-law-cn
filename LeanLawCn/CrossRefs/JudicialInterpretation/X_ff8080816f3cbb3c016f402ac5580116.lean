-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8080816f3cbb3c016f402ac5580116
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8080816f3cbb3c016f402ac5580116

/-! # 最高人民法院关于审理行政协议案件若干问题的规定：引用其他法律

按目标计一共 6 处。6 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国行政诉讼法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f`，2017-07-01 施行的现行文本）6 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf858550a0f : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第十二条第一款第十一项", target := .item 12 1 11 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第四十九条第三项", target := .itemOfArticle 49 3 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第七十五条", target := .article 75 },
   { fromArticle := 16, fromPara := 2, fromItem := 0, piece := 1, text := "第七十条", target := .article 70 },
   { fromArticle := 16, fromPara := 3, fromItem := 0, piece := 1, text := "第七十八条", target := .article 78 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "第七十八条", target := .article 78 }]

/-- 《中华人民共和国行政诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.skeleton to_D_2c909fdd678bf17901678bf858550a0f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8080816f3cbb3c016f402ac5580116.articles to_D_2c909fdd678bf17901678bf858550a0f = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8080816f3cbb3c016f402ac5580116
