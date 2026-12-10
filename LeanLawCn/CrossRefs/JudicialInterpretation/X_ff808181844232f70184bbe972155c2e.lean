-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181844232f70184bbe972155c2e
import LeanLawCn.Corpus.Law.D_ff8080816f3cbb3c016f46242d6127ed
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181844232f70184bbe972155c2e

/-! # 最高人民法院、最高人民检察院关于办理危害药品安全刑事案件适用法律若干问题的解释：引用其他法律

按目标计一共 31 处。31 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国刑法》（`LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92`，2021-03-01 施行的现行文本）21 处，都找得到。 -/
def to_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十一条", target := .article 141 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十一条", target := .article 141 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十一条", target := .article 141 },
   { fromArticle := 5, fromPara := 2, fromItem := 0, piece := 3, text := "第一百四十二条", target := .article 142 },
   { fromArticle := 5, fromPara := 3, fromItem := 0, piece := 3, text := "第一百四十二条", target := .article 142 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十一条", target := .article 141 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 3, text := "第一百四十二条", target := .article 142 },
   { fromArticle := 6, fromPara := 2, fromItem := 0, piece := 1, text := "第一百四十一条", target := .article 141 },
   { fromArticle := 6, fromPara := 2, fromItem := 0, piece := 3, text := "第一百四十二条", target := .article 142 },
   { fromArticle := 6, fromPara := 2, fromItem := 0, piece := 5, text := "第一百四十一条", target := .article 141 },
   { fromArticle := 6, fromPara := 2, fromItem := 0, piece := 7, text := "第一百四十二条", target := .article 142 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十二条之一", target := .article ⟨142, 1⟩ },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 3, text := "第一百四十二条之一", target := .article ⟨142, 1⟩ },
   { fromArticle := 8, fromPara := 2, fromItem := 0, piece := 1, text := "第一百四十二条之一", target := .article ⟨142, 1⟩ },
   { fromArticle := 8, fromPara := 3, fromItem := 0, piece := 1, text := "第一百四十二条之一", target := .article ⟨142, 1⟩ },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十条", target := .article 140 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十二条", target := .article 222 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第三百一十二条", target := .article 312 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 3, text := "第二百六十六条", target := .article 266 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十一条", target := .article 141 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 3, text := "第一百四十二条", target := .article 142 }]

/-- 《中华人民共和国刑法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.skeleton to_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181844232f70184bbe972155c2e.articles to_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 引用《中华人民共和国药品管理法》（`LeanLawCn.Corpus.Law.D_ff8080816f3cbb3c016f46242d6127ed`，2019-12-01 施行的现行文本）10 处，都找得到。 -/
def to_D_ff8080816f3cbb3c016f46242d6127ed : List Ref :=
  [{ fromArticle := 19, fromPara := 2, fromItem := 0, piece := 1, text := "《中华人民共和国药品管理法》第九十八条第二款第二项、第四项", target := .item 98 2 2 },
   { fromArticle := 19, fromPara := 2, fromItem := 0, piece := 1, text := "《中华人民共和国药品管理法》第九十八条第二款第二项、第四项", target := .item 98 2 4 },
   { fromArticle := 19, fromPara := 2, fromItem := 0, piece := 3, text := "第三款第三项至第六项", target := .item 98 3 3 },
   { fromArticle := 19, fromPara := 2, fromItem := 0, piece := 3, text := "第三款第三项至第六项", target := .item 98 3 4 },
   { fromArticle := 19, fromPara := 2, fromItem := 0, piece := 3, text := "第三款第三项至第六项", target := .item 98 3 5 },
   { fromArticle := 19, fromPara := 2, fromItem := 0, piece := 3, text := "第三款第三项至第六项", target := .item 98 3 6 },
   { fromArticle := 19, fromPara := 2, fromItem := 0, piece := 5, text := "《中华人民共和国药品管理法》第九十八条第二款", target := .para 98 2 },
   { fromArticle := 19, fromPara := 2, fromItem := 0, piece := 7, text := "第三款", target := .para 98 3 },
   { fromArticle := 19, fromPara := 2, fromItem := 0, piece := 9, text := "第九十八条第二款第二项", target := .item 98 2 2 },
   { fromArticle := 19, fromPara := 2, fromItem := 0, piece := 11, text := "第三款第六项", target := .item 98 3 6 }]

/-- 《中华人民共和国药品管理法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f3cbb3c016f46242d6127ed_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f3cbb3c016f46242d6127ed.skeleton to_D_ff8080816f3cbb3c016f46242d6127ed = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f3cbb3c016f46242d6127ed_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181844232f70184bbe972155c2e.articles to_D_ff8080816f3cbb3c016f46242d6127ed = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181844232f70184bbe972155c2e
