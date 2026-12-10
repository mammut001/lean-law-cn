-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92

namespace LeanLawCn.CrossRefs.Law.X_2c909fdd678bf17901678bf74c26069f

/-! # 中华人民共和国国家赔偿法：引用其他法律

按目标计一共 6 处。6 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国刑法》（`LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92`，2021-03-01 施行的现行文本）2 处，都找得到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 19, fromPara := 1, fromItem := 2, piece := 1, text := "第十七条", target := .article 17 },
   { fromArticle := 19, fromPara := 1, fromItem := 2, piece := 3, text := "第十八条", target := .article 18 }]

/-- 《中华人民共和国刑法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.skeleton to_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f.articles to_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 引用《中华人民共和国刑事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351`，2018-10-26 施行的现行文本）4 处，都找得到。其中 4 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8080816f135f46016f1d1b81b01351 : List Ref :=
  [{ fromArticle := 19, fromPara := 1, fromItem := 3, piece := 1, text := "第十五条", target := .article 15 },
   { fromArticle := 19, fromPara := 1, fromItem := 3, piece := 3, text := "第一百七十三条第二款", target := .para 173 2 },
   { fromArticle := 19, fromPara := 1, fromItem := 3, piece := 5, text := "第二百七十三条第二款", target := .para 273 2 },
   { fromArticle := 19, fromPara := 1, fromItem := 3, piece := 7, text := "第二百七十九条", target := .article 279 }]

/-- 《中华人民共和国刑事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f135f46016f1d1b81b01351_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.skeleton to_D_ff8080816f135f46016f1d1b81b01351 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f135f46016f1d1b81b01351_quoted : allQuoted LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f.articles to_D_ff8080816f135f46016f1d1b81b01351 = true := by decide +kernel

end LeanLawCn.CrossRefs.Law.X_2c909fdd678bf17901678bf74c26069f
