-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc574cd10a68
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f216bf96b1ae6

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffc574cd10a68

/-! # 最高人民法院关于审理行政许可案件若干问题的规定：引用其他法律

按目标计一共 3 处。3 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国行政许可法》（`LeanLawCn.Corpus.Law.D_ff8080816f135f46016f216bf96b1ae6`，2019-04-23 施行的现行文本）3 处，都找得到。其中 3 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8080816f135f46016f216bf96b1ae6 : List Ref :=
  [{ fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第二十六条第二款", target := .para 26 2 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第八条第二款", target := .para 8 2 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第十二条第（二）项", target := .itemOfArticle 12 2 }]

/-- 《中华人民共和国行政许可法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f135f46016f216bf96b1ae6_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f135f46016f216bf96b1ae6.skeleton to_D_ff8080816f135f46016f216bf96b1ae6 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f135f46016f216bf96b1ae6_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc574cd10a68.articles to_D_ff8080816f135f46016f216bf96b1ae6 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffc574cd10a68
