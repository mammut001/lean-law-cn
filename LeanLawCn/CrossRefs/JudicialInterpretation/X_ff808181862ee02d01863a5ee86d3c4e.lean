-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181862ee02d01863a5ee86d3c4e
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.Corpus.Law.D_ff8081817a66b816017a7956b7db0ad4

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181862ee02d01863a5ee86d3c4e

/-! # 最高人民法院、最高人民检察院关于办理危害生产安全刑事案件适用法律若干问题的解释（二）：引用其他法律

按目标计一共 22 处。22 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国刑法》（`LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92`，2021-03-01 施行的现行文本）21 处，都找得到。 -/
def to_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一百三十四条第二款", target := .para 134 2 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 1, text := "第一百三十四条第二款", target := .para 134 2 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第一百三十四条之一", target := .article ⟨134, 1⟩ },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第一百三十四条之一第二项", target := .itemOfArticle ⟨134, 1⟩ 2 },
   { fromArticle := 3, fromPara := 2, fromItem := 0, piece := 3, text := "第三百八十九条", target := .article 389 },
   { fromArticle := 3, fromPara := 2, fromItem := 0, piece := 5, text := "第三百九十三条", target := .article 393 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第一百三十四条第二款", target := .para 134 2 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 3, text := "第一百三十四条之一第二项", target := .itemOfArticle ⟨134, 1⟩ 2 },
   { fromArticle := 4, fromPara := 2, fromItem := 0, piece := 1, text := "第一百三十四条之一第三项", target := .itemOfArticle ⟨134, 1⟩ 3 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第一百三十四条之一", target := .article ⟨134, 1⟩ },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 3, text := "第一百三十四条", target := .article 134 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 5, text := "第一百三十五条至第一百三十九条", target := .articleRange 135 139 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十九条第一款", target := .para 229 1 },
   { fromArticle := 6, fromPara := 2, fromItem := 0, piece := 1, text := "第二百二十九条第一款", target := .para 229 1 },
   { fromArticle := 6, fromPara := 3, fromItem := 0, piece := 3, text := "第二百二十九条第三款", target := .para 229 3 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十九条第一款", target := .para 229 1 },
   { fromArticle := 7, fromPara := 2, fromItem := 0, piece := 1, text := "第二百二十九条第一款第三项", target := .item 229 1 3 },
   { fromArticle := 7, fromPara := 3, fromItem := 0, piece := 1, text := "第二百二十九条第一款", target := .para 229 1 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十九条第三款", target := .para 229 3 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十九条", target := .article 229 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第一百三十四条之一", target := .article ⟨134, 1⟩ }]

/-- 《中华人民共和国刑法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.skeleton to_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181862ee02d01863a5ee86d3c4e.articles to_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 引用《中华人民共和国安全生产法》（`LeanLawCn.Corpus.Law.D_ff8081817a66b816017a7956b7db0ad4`，2021-09-01 施行的现行文本）1 处，都找得到。 -/
def to_D_ff8081817a66b816017a7956b7db0ad4 : List Ref :=
  [{ fromArticle := 4, fromPara := 2, fromItem := 0, piece := 3, text := "第一百一十七条", target := .article 117 }]

/-- 《中华人民共和国安全生产法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081817a66b816017a7956b7db0ad4_found : unresolved LeanLawCn.Corpus.Law.D_ff8081817a66b816017a7956b7db0ad4.skeleton to_D_ff8081817a66b816017a7956b7db0ad4 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081817a66b816017a7956b7db0ad4_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181862ee02d01863a5ee86d3c4e.articles to_D_ff8081817a66b816017a7956b7db0ad4 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181862ee02d01863a5ee86d3c4e
