-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081818a1cb709018a6e34fa9b321b
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf63c7c0343
import LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e32b94d7de6

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8081818a1cb709018a6e34fa9b321b

/-! # 证券公司风险处置条例：引用其他法律

按目标计一共 6 处。6 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国企业破产法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf63c7c0343`，2007-06-01 施行的现行文本）3 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf63c7c0343 : List Ref :=
  [{ fromArticle := 37, fromPara := 1, fromItem := 0, piece := 1, text := "《企业破产法》第二条", target := .article 2 },
   { fromArticle := 38, fromPara := 1, fromItem := 0, piece := 1, text := "《企业破产法》第二条", target := .article 2 },
   { fromArticle := 44, fromPara := 1, fromItem := 0, piece := 1, text := "《企业破产法》第八十七条第二款", target := .para 87 2 }]

/-- 《中华人民共和国企业破产法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf63c7c0343_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf63c7c0343.skeleton to_D_2c909fdd678bf17901678bf63c7c0343 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf63c7c0343_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081818a1cb709018a6e34fa9b321b.articles to_D_2c909fdd678bf17901678bf63c7c0343 = true := by decide +kernel

/-- 引用《中华人民共和国证券法》（`LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e32b94d7de6`，2020-03-01 施行的现行文本）3 处，都找得到。 -/
def to_D_ff80808171e9e18101727e32b94d7de6 : List Ref :=
  [{ fromArticle := 38, fromPara := 2, fromItem := 0, piece := 1, text := "《证券法》第一百二十二条", target := .article 122 },
   { fromArticle := 43, fromPara := 1, fromItem := 0, piece := 1, text := "《证券法》第一百二十二条", target := .article 122 },
   { fromArticle := 44, fromPara := 1, fromItem := 0, piece := 3, text := "《证券法》第一百二十二条", target := .article 122 }]

/-- 《中华人民共和国证券法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff80808171e9e18101727e32b94d7de6_found : unresolved LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e32b94d7de6.skeleton to_D_ff80808171e9e18101727e32b94d7de6 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff80808171e9e18101727e32b94d7de6_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081818a1cb709018a6e34fa9b321b.articles to_D_ff80808171e9e18101727e32b94d7de6 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8081818a1cb709018a6e34fa9b321b
