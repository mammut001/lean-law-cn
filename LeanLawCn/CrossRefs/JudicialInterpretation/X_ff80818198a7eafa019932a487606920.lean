-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818198a7eafa019932a487606920
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80818198a7eafa019932a487606920

/-! # 最高人民法院、最高人民检察院关于办理掩饰、隐瞒犯罪所得、犯罪所得收益刑事案件适用法律若干问题的解释：引用其他法律

按目标计一共 5 处。5 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国刑法》（`LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92`，2021-03-01 施行的现行文本）5 处，都找得到。 -/
def to_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第三百一十二条", target := .article 312 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 1, text := "第三百一十二条", target := .article 312 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第三百一十二条", target := .article 312 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第三百一十二条第一款", target := .para 312 1 },
   { fromArticle := 5, fromPara := 2, fromItem := 0, piece := 5, text := "第三百一十二条第一款", target := .para 312 1 }]

/-- 《中华人民共和国刑法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.skeleton to_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818198a7eafa019932a487606920.articles to_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80818198a7eafa019932a487606920
