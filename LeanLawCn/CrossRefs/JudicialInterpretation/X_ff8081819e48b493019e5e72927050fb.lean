-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b493019e5e72927050fb
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f413475081cf7
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181d823c50181ffd1b39b5e54

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081819e48b493019e5e72927050fb

/-! # 最高人民法院关于审理道路交通事故损害赔偿案件适用法律若干问题的解释（二）：引用其他法律

按目标计一共 4 处。4 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）2 处，都找得到。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第一千二百一十三条", target := .article 1213 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 3, text := "第七编", target := .book 7 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b493019e5e72927050fb.articles to_CivilCode = true := by decide +kernel

/-- 引用《机动车交通事故责任强制保险条例》（`LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f413475081cf7`，2019-03-02 施行的现行文本）1 处，都找得到。 -/
def to_D_ff8080816f3cbb3c016f413475081cf7 : List Ref :=
  [{ fromArticle := 5, fromPara := 2, fromItem := 0, piece := 2, text := "《机动车交通事故责任强制保险条例》第四十三条", target := .article 43 }]

/-- 《机动车交通事故责任强制保险条例》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f3cbb3c016f413475081cf7_found : unresolved LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f413475081cf7.skeleton to_D_ff8080816f3cbb3c016f413475081cf7 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f3cbb3c016f413475081cf7_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b493019e5e72927050fb.articles to_D_ff8080816f3cbb3c016f413475081cf7 = true := by decide +kernel

/-- 引用《最高人民法院关于审理人身损害赔偿案件适用法律若干问题的解释》（`LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181d823c50181ffd1b39b5e54`，2022-05-01 施行的现行文本）1 处，都找得到。 -/
def to_D_ff80818181d823c50181ffd1b39b5e54 : List Ref :=
  [{ fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "《最高人民法院关于审理人身损害赔偿案件适用法律若干问题的解释》第十二条", target := .article 12 }]

/-- 《最高人民法院关于审理人身损害赔偿案件适用法律若干问题的解释》现行文本里，这些目标都找得到。 -/
theorem to_D_ff80818181d823c50181ffd1b39b5e54_found : unresolved LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181d823c50181ffd1b39b5e54.skeleton to_D_ff80818181d823c50181ffd1b39b5e54 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff80818181d823c50181ffd1b39b5e54_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b493019e5e72927050fb.articles to_D_ff80818181d823c50181ffd1b39b5e54 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081819e48b493019e5e72927050fb
