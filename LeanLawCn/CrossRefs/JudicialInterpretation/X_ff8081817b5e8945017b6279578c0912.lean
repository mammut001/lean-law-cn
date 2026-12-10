-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b5e8945017b6279578c0912
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f21669bcd1abd

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081817b5e8945017b6279578c0912

/-! # 人民检察院行政诉讼监督规则：引用其他法律

按目标计一共 10 处。10 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国行政诉讼法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f`，2017-07-01 施行的现行文本）9 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf858550a0f : List Ref :=
  [{ fromArticle := 82, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国行政诉讼法》第九十一条第二项", target := .itemOfArticle 91 2 },
   { fromArticle := 83, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国行政诉讼法》第九十一条第三项", target := .itemOfArticle 91 3 },
   { fromArticle := 84, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国行政诉讼法》第九十一条第四项", target := .itemOfArticle 91 4 },
   { fromArticle := 85, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国行政诉讼法》第九十一条第五项", target := .itemOfArticle 91 5 },
   { fromArticle := 94, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国行政诉讼法》第九十一条", target := .article 91 },
   { fromArticle := 94, fromPara := 1, fromItem := 0, piece := 3, text := "第九十三条", target := .article 93 },
   { fromArticle := 103, fromPara := 2, fromItem := 0, piece := 0, text := "《中华人民共和国行政诉讼法》第九十三条第三款", target := .para 93 3 },
   { fromArticle := 104, fromPara := 1, fromItem := 4, piece := 1, text := "《中华人民共和国行政诉讼法》第五十二条", target := .article 52 },
   { fromArticle := 111, fromPara := 1, fromItem := 6, piece := 1, text := "《中华人民共和国行政诉讼法》第九十六条", target := .article 96 }]

/-- 《中华人民共和国行政诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.skeleton to_D_2c909fdd678bf17901678bf858550a0f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b5e8945017b6279578c0912.articles to_D_2c909fdd678bf17901678bf858550a0f = true := by decide +kernel

/-- 引用《中华人民共和国法官法》（`LeanLawCn.Corpus.Law.D_ff8080816f135f46016f21669bcd1abd`，2019-10-01 施行的现行文本）1 处，都找得到。 -/
def to_D_ff8080816f135f46016f21669bcd1abd : List Ref :=
  [{ fromArticle := 105, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国法官法》第四十六条", target := .article 46 }]

/-- 《中华人民共和国法官法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f135f46016f21669bcd1abd_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f135f46016f21669bcd1abd.skeleton to_D_ff8080816f135f46016f21669bcd1abd = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f135f46016f21669bcd1abd_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b5e8945017b6279578c0912.articles to_D_ff8080816f135f46016f21669bcd1abd = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081817b5e8945017b6279578c0912
