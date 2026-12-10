-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e75f880178006a30861ac3
import LeanLawCn.CivilCode.Skeleton

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80808177e75f880178006a30861ac3

/-! # 最高人民法院关于适用《中华人民共和国民法典》继承编的解释（一）：引用其他法律

按目标计一共 13 处。13 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）13 处，都找得到。其中 13 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 1, fromPara := 2, fromItem := 0, piece := 1, text := "第四十八条", target := .article 48 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百三十条", target := .article 1130 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百二十五条", target := .article 1125 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百二十五条第一款第三项", target := .item 1125 1 3 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百二十五条第一款第一项或者第二项", target := .item 1125 1 1 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百二十五条第一款第一项或者第二项", target := .item 1125 1 2 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百二十五条第一款第四项", target := .item 1125 1 4 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百二十七条", target := .article 1127 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 3, text := "第一千一百三十一条", target := .article 1131 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百二十九条", target := .article 1129 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百三十一条", target := .article 1131 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百三十一条", target := .article 1131 },
   { fromArticle := 41, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百三十一条", target := .article 1131 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e75f880178006a30861ac3.articles to_CivilCode = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80808177e75f880178006a30861ac3
