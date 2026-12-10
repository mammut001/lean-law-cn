-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818bd27b26018bfbac49d92cda
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1c5dbc0f106d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081818bd27b26018bfbac49d92cda

/-! # 最高人民法院关于综合治理类司法建议工作若干问题的规定：引用其他法律

按目标计一共 2 处。2 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国人民法院组织法》（`LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1c5dbc0f106d`，2019-01-01 施行的现行文本）2 处，都找得到。 -/
def to_D_ff8080816f135f46016f1c5dbc0f106d : List Ref :=
  [{ fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国人民法院组织法》第三十七条第一款第四项", target := .item 37 1 4 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国人民法院组织法》第九条", target := .article 9 }]

/-- 《中华人民共和国人民法院组织法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f135f46016f1c5dbc0f106d_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1c5dbc0f106d.skeleton to_D_ff8080816f135f46016f1c5dbc0f106d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f135f46016f1c5dbc0f106d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818bd27b26018bfbac49d92cda.articles to_D_ff8080816f135f46016f1c5dbc0f106d = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081818bd27b26018bfbac49d92cda
