-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ad1d60f82220
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f217645451b35

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df6140179ad1d60f82220

/-! # 最高人民法院关于审理涉及驰名商标保护的民事纠纷案件应用法律若干问题的解释：引用其他法律

按目标计一共 9 处。9 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国商标法》（`LeanLawCn.Corpus.Law.D_ff8080816f135f46016f217645451b35`，2019-11-01 施行的现行文本）9 处，都找得到。 -/
def to_D_ff8080816f135f46016f217645451b35 : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 1, piece := 1, text := "第十三条", target := .article 13 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第十四条第一款", target := .para 14 1 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第十三条第二款", target := .para 13 2 },
   { fromArticle := 9, fromPara := 2, fromItem := 0, piece := 1, text := "第十三条第三款", target := .para 13 3 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第十三条", target := .article 13 },
   { fromArticle := 11, fromPara := 1, fromItem := 1, piece := 1, text := "第四十五条第一款", target := .para 45 1 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第十条", target := .article 10 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 3, text := "第十一条", target := .article 11 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 5, text := "第十二条", target := .article 12 }]

/-- 《中华人民共和国商标法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f135f46016f217645451b35_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f135f46016f217645451b35.skeleton to_D_ff8080816f135f46016f217645451b35 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f135f46016f217645451b35_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ad1d60f82220.articles to_D_ff8080816f135f46016f217645451b35 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df6140179ad1d60f82220
