-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081819ff54a6401a0e6c0c9083735
import LeanLawCn.Corpus.Law.D_ff8081817d99a43a017dbd2663521c3f

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8081819ff54a6401a0e6c0c9083735

/-! # 中华人民共和国审计法实施条例：引用其他法律

按目标计一共 17 处。17 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国审计法》（`LeanLawCn.Corpus.Law.D_ff8081817d99a43a017dbd2663521c3f`，2022-01-01 施行的现行文本）17 处，都找得到。 -/
def to_D_ff8081817d99a43a017dbd2663521c3f : List Ref :=
  [{ fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "第十九条", target := .article 19 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "第二十二条", target := .article 22 },
   { fromArticle := 24, fromPara := 1, fromItem := 0, piece := 1, text := "第二十三条", target := .article 23 },
   { fromArticle := 25, fromPara := 1, fromItem := 0, piece := 1, text := "第二十三条", target := .article 23 },
   { fromArticle := 26, fromPara := 1, fromItem := 0, piece := 1, text := "第二十四条", target := .article 24 },
   { fromArticle := 27, fromPara := 1, fromItem := 0, piece := 1, text := "第二十五条", target := .article 25 },
   { fromArticle := 33, fromPara := 1, fromItem := 0, piece := 1, text := "第三十四条", target := .article 34 },
   { fromArticle := 35, fromPara := 1, fromItem := 0, piece := 1, text := "第三十七条", target := .article 37 },
   { fromArticle := 36, fromPara := 1, fromItem := 0, piece := 1, text := "第三十八条", target := .article 38 },
   { fromArticle := 37, fromPara := 1, fromItem := 0, piece := 1, text := "第三十八条", target := .article 38 },
   { fromArticle := 38, fromPara := 1, fromItem := 0, piece := 1, text := "第四十条", target := .article 40 },
   { fromArticle := 39, fromPara := 1, fromItem := 0, piece := 1, text := "第四十一条", target := .article 41 },
   { fromArticle := 42, fromPara := 1, fromItem := 0, piece := 1, text := "第四十二条", target := .article 42 },
   { fromArticle := 54, fromPara := 1, fromItem := 0, piece := 1, text := "第四十九条", target := .article 49 },
   { fromArticle := 55, fromPara := 1, fromItem := 0, piece := 1, text := "第四十九条", target := .article 49 },
   { fromArticle := 58, fromPara := 1, fromItem := 0, piece := 1, text := "第十八条", target := .article 18 },
   { fromArticle := 58, fromPara := 1, fromItem := 0, piece := 3, text := "第十九条", target := .article 19 }]

/-- 《中华人民共和国审计法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081817d99a43a017dbd2663521c3f_found : unresolved LeanLawCn.Corpus.Law.D_ff8081817d99a43a017dbd2663521c3f.skeleton to_D_ff8081817d99a43a017dbd2663521c3f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081817d99a43a017dbd2663521c3f_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081819ff54a6401a0e6c0c9083735.articles to_D_ff8081817d99a43a017dbd2663521c3f = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8081819ff54a6401a0e6c0c9083735
