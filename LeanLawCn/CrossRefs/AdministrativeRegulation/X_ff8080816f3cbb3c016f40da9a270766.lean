-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40da9a270766
import LeanLawCn.Corpus.Law.D_ff8081819667441b019686946a752bbd

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f40da9a270766

/-! # 中华人民共和国传染病防治法实施办法：引用其他法律

按目标计一共 6 处。6 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国传染病防治法》（`LeanLawCn.Corpus.Law.D_ff8081819667441b019686946a752bbd`，2025-09-01 施行的现行文本）6 处，都找得到。其中 6 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081819667441b019686946a752bbd : List Ref :=
  [{ fromArticle := 3, fromPara := 2, fromItem := 0, piece := 1, text := "《传染病防治法》第三十二条第一款", target := .para 32 1 },
   { fromArticle := 53, fromPara := 1, fromItem := 0, piece := 1, text := "《传染病防治法》第二十五条", target := .article 25 },
   { fromArticle := 53, fromPara := 1, fromItem := 0, piece := 3, text := "《传染病防治法》第二十五条第一款", target := .para 25 1 },
   { fromArticle := 54, fromPara := 1, fromItem := 0, piece := 1, text := "《传染病防治法》第二十五条", target := .article 25 },
   { fromArticle := 55, fromPara := 4, fromItem := 0, piece := 3, text := "《传染病防治法》第二十八条第三款", target := .para 28 3 },
   { fromArticle := 73, fromPara := 6, fromItem := 0, piece := 1, text := "《传染病防治法》第二十五条", target := .article 25 }]

/-- 《中华人民共和国传染病防治法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081819667441b019686946a752bbd_found : unresolved LeanLawCn.Corpus.Law.D_ff8081819667441b019686946a752bbd.skeleton to_D_ff8081819667441b019686946a752bbd = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081819667441b019686946a752bbd_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40da9a270766.articles to_D_ff8081819667441b019686946a752bbd = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f40da9a270766
