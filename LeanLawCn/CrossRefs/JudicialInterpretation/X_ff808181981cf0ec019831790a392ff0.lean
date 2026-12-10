-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181981cf0ec019831790a392ff0
import LeanLawCn.CivilCode.Skeleton

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181981cf0ec019831790a392ff0

/-! # 最高人民法院关于适用《中华人民共和国民法典》婚姻家庭编的解释（二）：引用其他法律

按目标计一共 18 处。18 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）18 处，都找得到。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零五十一条第一项", target := .itemOfArticle 1051 1 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第五百三十八条", target := .article 538 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 3, text := "第五百三十九条", target := .article 539 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零六十六条", target := .article 1066 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 3, text := "第一千零九十二条", target := .article 1092 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第一百五十七条", target := .article 157 },
   { fromArticle := 7, fromPara := 2, fromItem := 0, piece := 3, text := "第一千零六十六条", target := .article 1066 },
   { fromArticle := 7, fromPara := 2, fromItem := 0, piece := 5, text := "第一千零九十二条", target := .article 1092 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零八十七条", target := .article 1087 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第九百九十七条", target := .article 997 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零八十四条", target := .article 1084 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第三十五条", target := .article 35 },
   { fromArticle := 16, fromPara := 2, fromItem := 0, piece := 2, text := "第一千零八十四条", target := .article 1084 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零七十二条", target := .article 1072 },
   { fromArticle := 20, fromPara := 3, fromItem := 0, piece := 3, text := "第五百二十二条第二款", target := .para 522 2 },
   { fromArticle := 20, fromPara := 4, fromItem := 0, piece := 1, text := "第一千零八十七条", target := .article 1087 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零八十八条", target := .article 1088 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零九十条", target := .article 1090 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181981cf0ec019831790a392ff0.articles to_CivilCode = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181981cf0ec019831790a392ff0
