-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4133f0051cdd
import LeanLawCn.Corpus.Law.D_ff80818187aa32f90187bd2e440b052a

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f4133f0051cdd

/-! # 中华人民共和国反间谍法实施细则：引用其他法律

按目标计一共 9 处。9 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国反间谍法》（`LeanLawCn.Corpus.Law.D_ff80818187aa32f90187bd2e440b052a`，2023-07-01 施行的现行文本）9 处，都找得到。其中 9 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff80818187aa32f90187bd2e440b052a : List Ref :=
  [{ fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "《反间谍法》第三十九条", target := .article 39 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "《反间谍法》第八条", target := .article 8 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "《反间谍法》第七条", target := .article 7 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 0, text := "《反间谍法》第二十四条", target := .article 24 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 0, text := "《反间谍法》第二十五条", target := .article 25 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "《反间谍法》第二十七条", target := .article 27 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "《反间谍法》第二十九条", target := .article 29 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "《反间谍法》第三十条", target := .article 30 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "《反间谍法》第三十条", target := .article 30 }]

/-- 《中华人民共和国反间谍法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff80818187aa32f90187bd2e440b052a_found : unresolved LeanLawCn.Corpus.Law.D_ff80818187aa32f90187bd2e440b052a.skeleton to_D_ff80818187aa32f90187bd2e440b052a = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff80818187aa32f90187bd2e440b052a_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4133f0051cdd.articles to_D_ff80818187aa32f90187bd2e440b052a = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f4133f0051cdd
