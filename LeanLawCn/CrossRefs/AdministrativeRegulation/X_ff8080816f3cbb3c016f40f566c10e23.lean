-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40f566c10e23
import LeanLawCn.Corpus.Law.D_ff8081817ab231eb017abd617ef70519

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f40f566c10e23

/-! # 中华人民共和国道路交通安全法实施条例：引用其他法律

按目标计一共 4 处。4 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国道路交通安全法》（`LeanLawCn.Corpus.Law.D_ff8081817ab231eb017abd617ef70519`，2021-04-29 施行的现行文本）4 处，都找得到。其中 4 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081817ab231eb017abd617ef70519 : List Ref :=
  [{ fromArticle := 107, fromPara := 1, fromItem := 0, piece := 1, text := "第九十二条", target := .article 92 },
   { fromArticle := 107, fromPara := 1, fromItem := 0, piece := 3, text := "第九十五条", target := .article 95 },
   { fromArticle := 107, fromPara := 1, fromItem := 0, piece := 5, text := "第九十六条", target := .article 96 },
   { fromArticle := 107, fromPara := 1, fromItem := 0, piece := 7, text := "第九十八条", target := .article 98 }]

/-- 《中华人民共和国道路交通安全法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081817ab231eb017abd617ef70519_found : unresolved LeanLawCn.Corpus.Law.D_ff8081817ab231eb017abd617ef70519.skeleton to_D_ff8081817ab231eb017abd617ef70519 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081817ab231eb017abd617ef70519_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40f566c10e23.articles to_D_ff8081817ab231eb017abd617ef70519 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f40f566c10e23
