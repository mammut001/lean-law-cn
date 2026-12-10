-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179b0a6f0ae1888
import LeanLawCn.CivilCode.Skeleton

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df4000179b0a6f0ae1888

/-! # 最高人民法院关于审理医疗损害责任纠纷案件适用法律若干问题的解释：引用其他法律

按目标计一共 12 处。12 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）12 处，都找得到。其中 12 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第一千二百一十八条", target := .article 1218 },
   { fromArticle := 4, fromPara := 3, fromItem := 0, piece := 1, text := "第一千二百二十四条第一款", target := .para 1224 1 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第一千二百一十九条", target := .article 1219 },
   { fromArticle := 5, fromPara := 2, fromItem := 0, piece := 1, text := "第一千二百二十条", target := .article 1220 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第一千二百二十二条", target := .article 1222 },
   { fromArticle := 6, fromPara := 2, fromItem := 0, piece := 1, text := "第一千二百二十二条第二项", target := .itemOfArticle 1222 2 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第一千二百二十三条", target := .article 1223 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第一千二百一十九条第一款", target := .para 1219 1 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "第一千二百二十条", target := .article 1220 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百六十八条", target := .article 1168 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 3, text := "第一千一百七十一条", target := .article 1171 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 5, text := "第一千一百七十二条", target := .article 1172 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179b0a6f0ae1888.articles to_CivilCode = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df4000179b0a6f0ae1888
