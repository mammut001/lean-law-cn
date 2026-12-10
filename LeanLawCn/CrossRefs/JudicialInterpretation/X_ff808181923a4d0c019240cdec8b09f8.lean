-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181923a4d0c019240cdec8b09f8
import LeanLawCn.CivilCode.Skeleton

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181923a4d0c019240cdec8b09f8

/-! # 最高人民法院关于适用《中华人民共和国民法典》侵权责任编的解释（一）：引用其他法律

按目标计一共 25 处。25 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）25 处，都找得到。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百八十三条第一款", target := .para 1183 1 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第二十七条第一款", target := .para 27 1 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 3, text := "第一千零六十八条", target := .article 1068 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 5, text := "第一千一百八十八条", target := .article 1188 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零六十八条", target := .article 1068 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 3, text := "第一千零八十四条", target := .article 1084 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 5, text := "第一千一百八十八条", target := .article 1188 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零七十二条第二款", target := .para 1072 2 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百八十九条", target := .article 1189 },
   { fromArticle := 10, fromPara := 2, fromItem := 0, piece := 1, text := "第九百二十九条", target := .article 929 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百六十九条第二款", target := .para 1169 2 },
   { fromArticle := 14, fromPara := 3, fromItem := 0, piece := 1, text := "第一千二百零一条", target := .article 1201 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百九十一条第一款", target := .para 1191 1 },
   { fromArticle := 15, fromPara := 2, fromItem := 0, piece := 1, text := "第一千一百九十一条第一款", target := .para 1191 1 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百九十一条第二款", target := .para 1191 2 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百九十一条", target := .article 1191 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百六十五条", target := .article 1165 },
   { fromArticle := 18, fromPara := 2, fromItem := 0, piece := 1, text := "第一千一百六十五条", target := .article 1165 },
   { fromArticle := 18, fromPara := 2, fromItem := 0, piece := 3, text := "第一千一百九十三条", target := .article 1193 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "第一千二百零二条", target := .article 1202 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 3, text := "第一千二百零三条", target := .article 1203 },
   { fromArticle := 24, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百九十八条第二款", target := .para 1198 2 },
   { fromArticle := 24, fromPara := 1, fromItem := 0, piece := 3, text := "第一千二百五十四条", target := .article 1254 },
   { fromArticle := 25, fromPara := 2, fromItem := 0, piece := 1, text := "第一千一百九十八条第二款", target := .para 1198 2 },
   { fromArticle := 25, fromPara := 2, fromItem := 0, piece := 3, text := "第一千二百五十四条第一款", target := .para 1254 1 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181923a4d0c019240cdec8b09f8.articles to_CivilCode = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181923a4d0c019240cdec8b09f8
