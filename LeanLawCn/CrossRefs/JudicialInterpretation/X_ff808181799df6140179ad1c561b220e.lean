-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ad1c561b220e
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f217645451b35

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df6140179ad1c561b220e

/-! # 最高人民法院关于审理商标授权确权行政案件若干问题的规定：引用其他法律

按目标计一共 25 处。25 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国商标法》（`LeanLawCn.Corpus.Law.D_ff8080816f135f46016f217645451b35`，2019-11-01 施行的现行文本）24 处，都找得到。 -/
def to_D_ff8080816f135f46016f217645451b35 : List Ref :=
  [{ fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第十条第一款第（一）项", target := .item 10 1 1 },
   { fromArticle := 3, fromPara := 2, fromItem := 0, piece := 1, text := "第十条第一款第（八）项", target := .item 10 1 8 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第十条第一款第（七）项", target := .item 10 1 7 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第十条第一款第（八）项", target := .item 10 1 8 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第十条第二款", target := .para 10 2 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第十一条第一款第（一）项", target := .item 11 1 1 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第十一条第一款第（二）项", target := .item 11 1 2 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第十三条第二款", target := .para 13 2 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第十三条第三款", target := .para 13 3 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第三十条", target := .article 30 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 3, text := "第三十条", target := .article 30 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 5, text := "第十三条第三款", target := .para 13 3 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第十五条第一款", target := .para 15 1 },
   { fromArticle := 15, fromPara := 2, fromItem := 0, piece := 3, text := "第十五条第一款", target := .para 15 1 },
   { fromArticle := 15, fromPara := 3, fromItem := 0, piece := 1, text := "第十五条第一款", target := .para 15 1 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第十五条第二款", target := .para 15 2 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第十六条", target := .article 16 },
   { fromArticle := 17, fromPara := 2, fromItem := 0, piece := 1, text := "第十三条", target := .article 13 },
   { fromArticle := 17, fromPara := 2, fromItem := 0, piece := 3, text := "第三十条", target := .article 30 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "第三十二条", target := .article 32 },
   { fromArticle := 23, fromPara := 3, fromItem := 0, piece := 1, text := "第三十二条", target := .article 32 },
   { fromArticle := 24, fromPara := 1, fromItem := 0, piece := 1, text := "第四十四条第一款", target := .para 44 1 },
   { fromArticle := 25, fromPara := 1, fromItem := 0, piece := 1, text := "第四十五条第一款", target := .para 45 1 },
   { fromArticle := 26, fromPara := 1, fromItem := 0, piece := 1, text := "第四十九条第二款", target := .para 49 2 }]

/-- 《中华人民共和国商标法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f135f46016f217645451b35_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f135f46016f217645451b35.skeleton to_D_ff8080816f135f46016f217645451b35 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f135f46016f217645451b35_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ad1c561b220e.articles to_D_ff8080816f135f46016f217645451b35 = true := by decide +kernel

/-- 引用《中华人民共和国行政诉讼法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f`，2017-07-01 施行的现行文本）1 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf858550a0f : List Ref :=
  [{ fromArticle := 27, fromPara := 1, fromItem := 0, piece := 1, text := "第七十条第（三）项", target := .itemOfArticle 70 3 }]

/-- 《中华人民共和国行政诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.skeleton to_D_2c909fdd678bf17901678bf858550a0f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ad1c561b220e.articles to_D_2c909fdd678bf17901678bf858550a0f = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df6140179ad1c561b220e
