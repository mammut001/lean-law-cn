-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4088cfc203f2
import LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e32b94d7de6

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f4088cfc203f2

/-! # 证券公司监督管理条例：引用其他法律

按目标计一共 8 处。8 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国证券法》（`LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e32b94d7de6`，2020-03-01 施行的现行文本）8 处，都找得到。其中 8 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff80808171e9e18101727e32b94d7de6 : List Ref :=
  [{ fromArticle := 26, fromPara := 1, fromItem := 0, piece := 1, text := "《证券法》第一百二十五条", target := .article 125 },
   { fromArticle := 77, fromPara := 1, fromItem := 0, piece := 1, text := "《证券法》第一百九十八条", target := .article 198 },
   { fromArticle := 78, fromPara := 1, fromItem := 0, piece := 1, text := "《证券法》第二百零五条", target := .article 205 },
   { fromArticle := 79, fromPara := 1, fromItem := 0, piece := 1, text := "《证券法》第二百零八条", target := .article 208 },
   { fromArticle := 80, fromPara := 1, fromItem := 0, piece := 1, text := "《证券法》第二百一十条", target := .article 210 },
   { fromArticle := 81, fromPara := 1, fromItem := 0, piece := 1, text := "《证券法》第二百一十九条", target := .article 219 },
   { fromArticle := 82, fromPara := 1, fromItem := 0, piece := 1, text := "《证券法》第二百二十条", target := .article 220 },
   { fromArticle := 96, fromPara := 1, fromItem := 0, piece := 1, text := "《证券法》第一百五十五条", target := .article 155 }]

/-- 《中华人民共和国证券法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff80808171e9e18101727e32b94d7de6_found : unresolved LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e32b94d7de6.skeleton to_D_ff80808171e9e18101727e32b94d7de6 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff80808171e9e18101727e32b94d7de6_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4088cfc203f2.articles to_D_ff80808171e9e18101727e32b94d7de6 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f4088cfc203f2
