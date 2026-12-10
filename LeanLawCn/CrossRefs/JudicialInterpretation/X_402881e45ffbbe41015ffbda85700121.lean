-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbda85700121
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffbda85700121

/-! # 最高人民法院关于办理减刑、假释案件具体应用法律的规定：引用其他法律

按目标计一共 12 处。12 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国刑法》（`LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92`，2021-03-01 施行的现行文本）10 处，都找得到。其中 10 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第七十八条第一款", target := .para 78 1 },
   { fromArticle := 18, fromPara := 2, fromItem := 0, piece := 2, text := "第七十八条", target := .article 78 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "第八十一条第二款", target := .para 81 2 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第八十一条", target := .article 81 },
   { fromArticle := 24, fromPara := 1, fromItem := 0, piece := 1, text := "第八十一条第一款", target := .para 81 1 },
   { fromArticle := 30, fromPara := 1, fromItem := 0, piece := 1, text := "第八十六条", target := .article 86 },
   { fromArticle := 30, fromPara := 1, fromItem := 0, piece := 3, text := "第二款", target := .para 86 2 },
   { fromArticle := 35, fromPara := 1, fromItem := 0, piece := 1, text := "第七十条", target := .article 70 },
   { fromArticle := 36, fromPara := 1, fromItem := 0, piece := 1, text := "第七十条", target := .article 70 },
   { fromArticle := 37, fromPara := 1, fromItem := 0, piece := 1, text := "第七十条", target := .article 70 }]

/-- 《中华人民共和国刑法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.skeleton to_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbda85700121.articles to_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 引用《中华人民共和国刑事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351`，2018-10-26 施行的现行文本）2 处，都找得到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8080816f135f46016f1d1b81b01351 : List Ref :=
  [{ fromArticle := 38, fromPara := 1, fromItem := 0, piece := 1, text := "第二百五十三条", target := .article 253 },
   { fromArticle := 38, fromPara := 1, fromItem := 0, piece := 3, text := "第二百五十四条", target := .article 254 }]

/-- 《中华人民共和国刑事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f135f46016f1d1b81b01351_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.skeleton to_D_ff8080816f135f46016f1d1b81b01351 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f135f46016f1d1b81b01351_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbda85700121.articles to_D_ff8080816f135f46016f1d1b81b01351 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffbda85700121
