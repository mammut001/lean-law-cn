-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96962b017b9ba2bc640a13
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081817b96962b017b9ba2bc640a13

/-! # 最高人民法院关于正确确定县级以上地方人民政府行政诉讼被告资格若干问题的规定：引用其他法律

按目标计一共 3 处。3 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国行政诉讼法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f`，2017-07-01 施行的现行文本）3 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf858550a0f : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第二十六条第一款", target := .para 26 1 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第二十六条第一款", target := .para 26 1 },
   { fromArticle := 3, fromPara := 2, fromItem := 0, piece := 1, text := "第二十六条第一款", target := .para 26 1 }]

/-- 《中华人民共和国行政诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.skeleton to_D_2c909fdd678bf17901678bf858550a0f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96962b017b9ba2bc640a13.articles to_D_2c909fdd678bf17901678bf858550a0f = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081817b96962b017b9ba2bc640a13
