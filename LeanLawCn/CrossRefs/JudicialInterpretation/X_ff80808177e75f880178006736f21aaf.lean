-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e75f880178006736f21aaf
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80808177e75f880178006736f21aaf

/-! # 最高人民法院关于适用《中华人民共和国民法典》婚姻家庭编的解释（一）：引用其他法律

按目标计一共 51 处。51 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）50 处，都找得到。其中 50 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零四十二条", target := .article 1042 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 3, text := "第一千零七十九条", target := .article 1079 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 5, text := "第一千零九十一条", target := .article 1091 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零四十二条", target := .article 1042 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 3, text := "第一千零七十九条", target := .article 1079 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 5, text := "第一千零九十一条", target := .article 1091 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零四十三条", target := .article 1043 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零四十九条", target := .article 1049 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零四十九条", target := .article 1049 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零四十九条", target := .article 1049 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零五十一条", target := .article 1051 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零五十一条", target := .article 1051 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零五十一条", target := .article 1051 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零五十一条", target := .article 1051 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零五十一条", target := .article 1051 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零五十二条", target := .article 1052 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零五十二条", target := .article 1052 },
   { fromArticle := 19, fromPara := 2, fromItem := 0, piece := 1, text := "第一百五十二条第二款", target := .para 152 2 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零五十四条", target := .article 1054 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零七十九条第三款第五项", target := .item 1079 3 5 },
   { fromArticle := 24, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零六十二条第一款第三项", target := .item 1062 1 3 },
   { fromArticle := 25, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零六十二条", target := .article 1062 },
   { fromArticle := 29, fromPara := 2, fromItem := 0, piece := 1, text := "第一千零六十二条第一款第四项", target := .item 1062 1 4 },
   { fromArticle := 31, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零六十三条", target := .article 1063 },
   { fromArticle := 32, fromPara := 1, fromItem := 0, piece := 1, text := "第六百五十八条", target := .article 658 },
   { fromArticle := 37, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零六十五条第三款", target := .para 1065 3 },
   { fromArticle := 38, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零六十六条", target := .article 1066 },
   { fromArticle := 41, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零六十七条", target := .article 1067 },
   { fromArticle := 42, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零六十七条", target := .article 1067 },
   { fromArticle := 44, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零八十四条第三款", target := .para 1084 3 },
   { fromArticle := 62, fromPara := 1, fromItem := 0, piece := 1, text := "第三十六条第一款", target := .para 36 1 },
   { fromArticle := 63, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零七十九条第三款", target := .para 1079 3 },
   { fromArticle := 64, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零八十一条", target := .article 1081 },
   { fromArticle := 64, fromPara := 1, fromItem := 0, piece := 3, text := "第一千零七十九条第三款", target := .para 1079 3 },
   { fromArticle := 69, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零八十七条", target := .article 1087 },
   { fromArticle := 69, fromPara := 1, fromItem := 0, piece := 3, text := "第一千零八十九条", target := .article 1089 },
   { fromArticle := 69, fromPara := 2, fromItem := 0, piece := 1, text := "第一千零七十六条", target := .article 1076 },
   { fromArticle := 78, fromPara := 2, fromItem := 0, piece := 3, text := "第一千零八十七条第一款", target := .para 1087 1 },
   { fromArticle := 84, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零九十二条", target := .article 1092 },
   { fromArticle := 86, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零九十一条", target := .article 1091 },
   { fromArticle := 87, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零九十一条", target := .article 1091 },
   { fromArticle := 87, fromPara := 2, fromItem := 0, piece := 1, text := "第一千零九十一条", target := .article 1091 },
   { fromArticle := 87, fromPara := 3, fromItem := 0, piece := 1, text := "第一千零九十一条", target := .article 1091 },
   { fromArticle := 88, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零九十一条", target := .article 1091 },
   { fromArticle := 88, fromPara := 1, fromItem := 0, piece := 3, text := "第一千零九十一条", target := .article 1091 },
   { fromArticle := 88, fromPara := 1, fromItem := 1, piece := 1, text := "第一千零九十一条", target := .article 1091 },
   { fromArticle := 88, fromPara := 1, fromItem := 2, piece := 1, text := "第一千零九十一条", target := .article 1091 },
   { fromArticle := 88, fromPara := 1, fromItem := 3, piece := 1, text := "第一千零九十一条", target := .article 1091 },
   { fromArticle := 89, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零九十一条", target := .article 1091 },
   { fromArticle := 90, fromPara := 1, fromItem := 0, piece := 1, text := "第一千零九十一条", target := .article 1091 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e75f880178006736f21aaf.articles to_CivilCode = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 61, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十一条", target := .article 111 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e75f880178006736f21aaf.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80808177e75f880178006736f21aaf
