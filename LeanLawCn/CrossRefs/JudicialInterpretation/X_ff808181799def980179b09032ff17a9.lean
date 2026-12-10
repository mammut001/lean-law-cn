-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b09032ff17a9
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.Law.D_ff8081817ab231eb017abd617ef70519

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799def980179b09032ff17a9

/-! # 最高人民法院关于审理道路交通事故损害赔偿案件适用法律若干问题的解释：引用其他法律

按目标计一共 11 处。11 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）9 处，都找得到。其中 9 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一千二百零九条", target := .article 1209 },
   { fromArticle := 7, fromPara := 2, fromItem := 0, piece := 1, text := "第一千二百四十三条", target := .article 1243 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第七编第四章", target := .chapter 7 4 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百七十条", target := .article 1170 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 3, text := "第一千一百七十一条", target := .article 1171 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 5, text := "第一千一百七十二条", target := .article 1172 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 3, text := "第一千一百七十九条", target := .article 1179 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 5, text := "第一千一百八十三条", target := .article 1183 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第一千二百一十三条", target := .article 1213 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b09032ff17a9.articles to_CivilCode = true := by decide +kernel

/-- 引用《中华人民共和国道路交通安全法》（`LeanLawCn.Corpus.Law.D_ff8081817ab231eb017abd617ef70519`，2021-04-29 施行的现行文本）2 处，都找得到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081817ab231eb017abd617ef70519 : List Ref :=
  [{ fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第七十六条", target := .article 76 },
   { fromArticle := 11, fromPara := 2, fromItem := 0, piece := 1, text := "第七十六条", target := .article 76 }]

/-- 《中华人民共和国道路交通安全法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081817ab231eb017abd617ef70519_found : unresolved LeanLawCn.Corpus.Law.D_ff8081817ab231eb017abd617ef70519.skeleton to_D_ff8081817ab231eb017abd617ef70519 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081817ab231eb017abd617ef70519_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b09032ff17a9.articles to_D_ff8081817ab231eb017abd617ef70519 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799def980179b09032ff17a9
