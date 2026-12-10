-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbd2fca8009c
import LeanLawCn.Corpus.Law.D_e29e88f12bc041d48b8b9086c4a4ece7
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffbd2fca8009c

/-! # 最高人民法院关于审理发生在我国管辖海域相关案件若干问题的规定（二）：引用其他法律

按目标计一共 8 处。8 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国渔业法》（`LeanLawCn.Corpus.Law.D_e29e88f12bc041d48b8b9086c4a4ece7`，2026-05-01 施行的现行文本）2 处，都找得到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_e29e88f12bc041d48b8b9086c4a4ece7 : List Ref :=
  [{ fromArticle := 1, fromPara := 2, fromItem := 0, piece := 1, text := "第二十三条", target := .article 23 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第四十一条", target := .article 41 }]

/-- 《中华人民共和国渔业法》现行文本里，这些目标都找得到。 -/
theorem to_D_e29e88f12bc041d48b8b9086c4a4ece7_found : unresolved LeanLawCn.Corpus.Law.D_e29e88f12bc041d48b8b9086c4a4ece7.skeleton to_D_e29e88f12bc041d48b8b9086c4a4ece7 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_e29e88f12bc041d48b8b9086c4a4ece7_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbd2fca8009c.articles to_D_e29e88f12bc041d48b8b9086c4a4ece7 = true := by decide +kernel

/-- 引用《中华人民共和国刑法》（`LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92`，2021-03-01 施行的现行文本）6 处，都找得到。其中 6 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第三百二十二条", target := .article 322 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十条", target := .article 340 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十一条第一款", target := .para 341 1 },
   { fromArticle := 5, fromPara := 2, fromItem := 0, piece := 3, text := "第三百四十一条第一款", target := .para 341 1 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第三百四十一条第一款", target := .para 341 1 },
   { fromArticle := 6, fromPara := 2, fromItem := 0, piece := 1, text := "第三百四十一条第一款", target := .para 341 1 }]

/-- 《中华人民共和国刑法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.skeleton to_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbd2fca8009c.articles to_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffbd2fca8009c
