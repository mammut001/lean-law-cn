-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbebb517021c
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b969375017b9b912cd009dc
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffbebb517021c

/-! # 最高人民法院、最高人民检察院关于适用犯罪嫌疑人、被告人逃匿、死亡案件违法所得没收程序若干问题的规定：引用其他法律

按目标计一共 9 处。9 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国刑事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351`，2018-10-26 施行的现行文本）8 处，都找得到。其中 8 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8080816f135f46016f1d1b81b01351 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十条第一款", target := .para 280 1 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十条第一款", target := .para 280 1 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十条第一款", target := .para 280 1 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十条第一款", target := .para 280 1 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十条第一款", target := .para 280 1 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十一条第三款", target := .para 281 3 },
   { fromArticle := 7, fromPara := 2, fromItem := 0, piece := 1, text := "第二百八十一条第二款", target := .para 281 2 },
   { fromArticle := 7, fromPara := 2, fromItem := 0, piece := 3, text := "第二百八十二条第二款", target := .para 282 2 }]

/-- 《中华人民共和国刑事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f135f46016f1d1b81b01351_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.skeleton to_D_ff8080816f135f46016f1d1b81b01351 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f135f46016f1d1b81b01351_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbebb517021c.articles to_D_ff8080816f135f46016f1d1b81b01351 = true := by decide +kernel

/-- 引用《最高人民法院关于适用《中华人民共和国刑事诉讼法》的解释》（`LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b969375017b9b912cd009dc`，2021-03-01 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081817b969375017b9b912cd009dc : List Ref :=
  [{ fromArticle := 13, fromPara := 2, fromItem := 0, piece := 1, text := "《最高人民法院关于适用〈中华人民共和国刑事诉讼法〉的解释》第四百零三条", target := .article 403 }]

/-- 《最高人民法院关于适用《中华人民共和国刑事诉讼法》的解释》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081817b969375017b9b912cd009dc_found : unresolved LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b969375017b9b912cd009dc.skeleton to_D_ff8081817b969375017b9b912cd009dc = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081817b969375017b9b912cd009dc_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbebb517021c.articles to_D_ff8081817b969375017b9b912cd009dc = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffbebb517021c
