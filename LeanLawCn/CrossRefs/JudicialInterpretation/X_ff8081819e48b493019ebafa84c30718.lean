-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b493019ebafa84c30718
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081819e48b493019ebafa84c30718

/-! # 最高人民法院、最高人民检察院关于适用刑事缺席审判程序若干问题的规定：引用其他法律

按目标计一共 23 处。23 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国刑事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351`，2018-10-26 施行的现行文本）20 处，都找得到。 -/
def to_D_ff8080816f135f46016f1d1b81b01351 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十一条第一款", target := .para 291 1 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十一条第一款", target := .para 291 1 },
   { fromArticle := 2, fromPara := 2, fromItem := 0, piece := 1, text := "第二百九十一条第一款", target := .para 291 1 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十一条第一款", target := .para 291 1 },
   { fromArticle := 3, fromPara := 2, fromItem := 0, piece := 1, text := "第二百九十一条第一款", target := .para 291 1 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十一条第一款", target := .para 291 1 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十一条第一款", target := .para 291 1 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十一条第一款", target := .para 291 1 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十一条第一款", target := .para 291 1 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十一条第一款", target := .para 291 1 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十一条第一款", target := .para 291 1 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十一条第一款", target := .para 291 1 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十一条第一款", target := .para 291 1 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第一百七十六条", target := .article 176 },
   { fromArticle := 16, fromPara := 2, fromItem := 0, piece := 1, text := "第一百七十六条", target := .article 176 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十一条", target := .article 291 },
   { fromArticle := 17, fromPara := 3, fromItem := 0, piece := 1, text := "第二百九十一条", target := .article 291 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十六条", target := .article 296 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "第二百九十六条", target := .article 296 },
   { fromArticle := 20, fromPara := 1, fromItem := 1, piece := 1, text := "第三编", target := .book 3 }]

/-- 《中华人民共和国刑事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f135f46016f1d1b81b01351_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.skeleton to_D_ff8080816f135f46016f1d1b81b01351 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f135f46016f1d1b81b01351_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b493019ebafa84c30718.articles to_D_ff8080816f135f46016f1d1b81b01351 = true := by decide +kernel

/-- 引用《中华人民共和国刑法》（`LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92`，2021-03-01 施行的现行文本）3 处，都找得到。 -/
def to_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 3, text := "第八章", target := .chapter 2 8 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 3, text := "第一章", target := .chapter 2 1 },
   { fromArticle := 2, fromPara := 2, fromItem := 0, piece := 3, text := "第二章", target := .chapter 2 2 }]

/-- 《中华人民共和国刑法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.skeleton to_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b493019ebafa84c30718.articles to_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081819e48b493019ebafa84c30718
