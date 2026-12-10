-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb0c10015ffb372f4c014f
import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40d5bc0f0659

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffb0c10015ffb372f4c014f

/-! # 最高人民法院关于审理工伤保险行政案件若干问题的规定：引用其他法律

按目标计一共 4 处。4 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《工伤保险条例》（`LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40d5bc0f0659`，2011-01-01 施行的现行文本）4 处，都找得到。 -/
def to_D_ff8080816f3cbb3c016f40d5bc0f0659 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "《工伤保险条例》第十四条第（六）项", target := .itemOfArticle 14 6 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 3, text := "第十六条第（二）项", target := .itemOfArticle 16 2 },
   { fromArticle := 1, fromPara := 1, fromItem := 0, piece := 5, text := "第十六条第（三）项", target := .itemOfArticle 16 3 },
   { fromArticle := 1, fromPara := 3, fromItem := 0, piece := 0, text := "《工伤保险条例》第十六条第（一）项", target := .itemOfArticle 16 1 }]

/-- 《工伤保险条例》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f3cbb3c016f40d5bc0f0659_found : unresolved LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40d5bc0f0659.skeleton to_D_ff8080816f3cbb3c016f40d5bc0f0659 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f3cbb3c016f40d5bc0f0659_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb0c10015ffb372f4c014f.articles to_D_ff8080816f3cbb3c016f40d5bc0f0659 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffb0c10015ffb372f4c014f
