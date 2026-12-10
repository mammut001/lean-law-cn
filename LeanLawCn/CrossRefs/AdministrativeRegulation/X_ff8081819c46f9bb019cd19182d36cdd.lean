-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081819c46f9bb019cd19182d36cdd
import LeanLawCn.Corpus.Law.D_f99c412df98b4ea396d6709c78703111

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8081819c46f9bb019cd19182d36cdd

/-! # 中华人民共和国货物进出口管理条例：引用其他法律

按目标计一共 6 处。6 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国对外贸易法》（`LeanLawCn.Corpus.Law.D_f99c412df98b4ea396d6709c78703111`，2026-03-01 施行的现行文本）6 处，都找得到。其中 6 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_f99c412df98b4ea396d6709c78703111 : List Ref :=
  [{ fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第十六条", target := .article 16 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第十五条", target := .article 15 },
   { fromArticle := 33, fromPara := 1, fromItem := 0, piece := 1, text := "第十六条", target := .article 16 },
   { fromArticle := 35, fromPara := 1, fromItem := 0, piece := 1, text := "第十五条", target := .article 15 },
   { fromArticle := 57, fromPara := 1, fromItem := 3, piece := 1, text := "第十五条", target := .article 15 },
   { fromArticle := 57, fromPara := 1, fromItem := 3, piece := 3, text := "第十六条", target := .article 16 }]

/-- 《中华人民共和国对外贸易法》现行文本里，这些目标都找得到。 -/
theorem to_D_f99c412df98b4ea396d6709c78703111_found : unresolved LeanLawCn.Corpus.Law.D_f99c412df98b4ea396d6709c78703111.skeleton to_D_f99c412df98b4ea396d6709c78703111 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_f99c412df98b4ea396d6709c78703111_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081819c46f9bb019cd19182d36cdd.articles to_D_f99c412df98b4ea396d6709c78703111 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8081819c46f9bb019cd19182d36cdd
