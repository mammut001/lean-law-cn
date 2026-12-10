-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e75f880178006e5ae91ae3
import LeanLawCn.CivilCode.Skeleton

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80808177e75f880178006e5ae91ae3

/-! # 最高人民法院关于适用《中华人民共和国民法典》物权编的解释（一）：引用其他法律

按目标计一共 16 处。16 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）16 处，都找得到。其中 16 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十条第二款", target := .para 220 2 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十一条第一款", target := .para 221 1 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十一条第二款", target := .para 221 2 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十五条", target := .article 225 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十九条", target := .article 229 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十九条至第二百三十一条", target := .articleRange 229 231 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 3, text := "第二百三十五条至第二百三十八条", target := .articleRange 235 238 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第三百零五条", target := .article 305 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第三百零五条", target := .article 305 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第三百一十一条第一款第一项", target := .item 311 1 1 },
   { fromArticle := 17, fromPara := 2, fromItem := 0, piece := 1, text := "第二百二十六条", target := .article 226 },
   { fromArticle := 17, fromPara := 2, fromItem := 0, piece := 3, text := "第二百二十七条", target := .article 227 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "第三百一十一条第一款第二项", target := .item 311 1 2 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十五条", target := .article 225 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 3, text := "第三百一十一条第一款第三项", target := .item 311 1 3 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "第三百一十一条", target := .article 311 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e75f880178006e5ae91ae3.articles to_CivilCode = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80808177e75f880178006e5ae91ae3
