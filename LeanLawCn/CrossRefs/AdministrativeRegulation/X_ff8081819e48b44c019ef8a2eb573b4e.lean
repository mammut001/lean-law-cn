-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081819e48b44c019ef8a2eb573b4e
import LeanLawCn.Corpus.Law.D_ff808181927b2d1a01930c4a79406d06

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8081819e48b44c019ef8a2eb573b4e

/-! # 中华人民共和国矿产资源法实施条例：引用其他法律

按目标计一共 12 处。12 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国矿产资源法》（`LeanLawCn.Corpus.Law.D_ff808181927b2d1a01930c4a79406d06`，2025-07-01 施行的现行文本）12 处，都找得到。 -/
def to_D_ff808181927b2d1a01930c4a79406d06 : List Ref :=
  [{ fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第九条", target := .article 9 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "第二十五条", target := .article 25 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "第二十八条第一项", target := .itemOfArticle 28 1 },
   { fromArticle := 35, fromPara := 1, fromItem := 0, piece := 1, text := "第三十四条第一款", target := .para 34 1 },
   { fromArticle := 50, fromPara := 2, fromItem := 0, piece := 1, text := "第四十六条第二款", target := .para 46 2 },
   { fromArticle := 59, fromPara := 1, fromItem := 0, piece := 1, text := "第五十五条第一款第六项", target := .item 55 1 6 },
   { fromArticle := 69, fromPara := 1, fromItem := 0, piece := 1, text := "第六十三条", target := .article 63 },
   { fromArticle := 69, fromPara := 1, fromItem := 0, piece := 3, text := "第六十四条", target := .article 64 },
   { fromArticle := 69, fromPara := 1, fromItem := 0, piece := 5, text := "第六十六条", target := .article 66 },
   { fromArticle := 69, fromPara := 1, fromItem := 0, piece := 7, text := "第六十七条", target := .article 67 },
   { fromArticle := 69, fromPara := 1, fromItem := 0, piece := 9, text := "第六十八条", target := .article 68 },
   { fromArticle := 72, fromPara := 1, fromItem := 0, piece := 1, text := "第六十四条", target := .article 64 }]

/-- 《中华人民共和国矿产资源法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181927b2d1a01930c4a79406d06_found : unresolved LeanLawCn.Corpus.Law.D_ff808181927b2d1a01930c4a79406d06.skeleton to_D_ff808181927b2d1a01930c4a79406d06 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181927b2d1a01930c4a79406d06_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081819e48b44c019ef8a2eb573b4e.articles to_D_ff808181927b2d1a01930c4a79406d06 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8081819e48b44c019ef8a2eb573b4e
