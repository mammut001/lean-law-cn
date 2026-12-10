-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f413547161d1e
import LeanLawCn.Corpus.Law.D_6bae366fd9f94fbf9450c48a68bfc68a

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f413547161d1e

/-! # 中华人民共和国环境保护税法实施条例：引用其他法律

按目标计一共 10 处。10 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国环境保护税法》（`LeanLawCn.Corpus.Law.D_6bae366fd9f94fbf9450c48a68bfc68a`，2025-10-28 施行的现行文本）10 处，都找得到。其中 10 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_6bae366fd9f94fbf9450c48a68bfc68a : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第六条第二款", target := .para 6 2 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第五条第一款", target := .para 5 1 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 3, text := "第十二条第一款第三项", target := .item 12 1 3 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第十条第二项", target := .itemOfArticle 10 2 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 3, text := "第十条第二项", target := .itemOfArticle 10 2 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第十三条", target := .article 13 },
   { fromArticle := 10, fromPara := 2, fromItem := 0, piece := 1, text := "第十三条", target := .article 13 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第十三条", target := .article 13 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第十七条", target := .article 17 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第二十条第二款", target := .para 20 2 }]

/-- 《中华人民共和国环境保护税法》现行文本里，这些目标都找得到。 -/
theorem to_D_6bae366fd9f94fbf9450c48a68bfc68a_found : unresolved LeanLawCn.Corpus.Law.D_6bae366fd9f94fbf9450c48a68bfc68a.skeleton to_D_6bae366fd9f94fbf9450c48a68bfc68a = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_6bae366fd9f94fbf9450c48a68bfc68a_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f413547161d1e.articles to_D_6bae366fd9f94fbf9450c48a68bfc68a = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f413547161d1e
