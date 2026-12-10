-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbf213c9028b
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffbf213c9028b

/-! # 最高人民法院、最高人民检察院关于办理危害计算机信息系统安全刑事案件应用法律若干问题的解释：引用其他法律

按目标计一共 20 处。20 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国刑法》（`LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92`，2021-03-01 施行的现行文本）20 处，都找得到。其中 20 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十五条第二款", target := .para 285 2 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 3, text := "第二百八十五条第二款", target := .para 285 2 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十五条第三款", target := .para 285 3 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十五条第三款", target := .para 285 3 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十六条第一款", target := .para 286 1 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 3, text := "第二款", target := .para 286 2 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十六条第三款", target := .para 286 3 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十六条第三款", target := .para 286 3 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第三百一十二条第一款", target := .para 312 1 },
   { fromArticle := 7, fromPara := 2, fromItem := 0, piece := 3, text := "第三百一十二条第一款", target := .para 312 1 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十五条", target := .article 285 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 3, text := "第二百八十六条", target := .article 286 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十五条", target := .article 285 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 3, text := "第二百八十六条", target := .article 286 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 5, text := "第二百八十五条", target := .article 285 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 7, text := "第二百八十六条", target := .article 286 },
   { fromArticle := 9, fromPara := 2, fromItem := 0, piece := 5, text := "第二百八十五条", target := .article 285 },
   { fromArticle := 9, fromPara := 2, fromItem := 0, piece := 7, text := "第二百八十六条", target := .article 286 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十五条", target := .article 285 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 3, text := "第二百八十六条", target := .article 286 }]

/-- 《中华人民共和国刑法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.skeleton to_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbf213c9028b.articles to_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffbf213c9028b
