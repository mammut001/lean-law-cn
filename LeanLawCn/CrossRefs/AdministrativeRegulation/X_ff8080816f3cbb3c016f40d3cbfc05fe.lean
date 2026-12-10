-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40d3cbfc05fe
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf62b2a02df

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f40d3cbfc05fe

/-! # 票据管理实施办法：引用其他法律

按目标计一共 7 处。7 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国票据法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf62b2a02df`，2004-08-28 施行的现行文本）7 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf62b2a02df : List Ref :=
  [{ fromArticle := 25, fromPara := 1, fromItem := 0, piece := 1, text := "第五十五条", target := .article 55 },
   { fromArticle := 27, fromPara := 1, fromItem := 0, piece := 1, text := "第六十二条", target := .article 62 },
   { fromArticle := 27, fromPara := 2, fromItem := 0, piece := 1, text := "第六十二条", target := .article 62 },
   { fromArticle := 28, fromPara := 1, fromItem := 0, piece := 1, text := "第六十三条", target := .article 63 },
   { fromArticle := 29, fromPara := 1, fromItem := 0, piece := 1, text := "第七十条第一款第(二)项", target := .item 70 1 2 },
   { fromArticle := 29, fromPara := 1, fromItem := 0, piece := 3, text := "第七十一条第一款第(二)项", target := .item 71 1 2 },
   { fromArticle := 30, fromPara := 1, fromItem := 0, piece := 1, text := "第一百零二条", target := .article 102 }]

/-- 《中华人民共和国票据法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf62b2a02df_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf62b2a02df.skeleton to_D_2c909fdd678bf17901678bf62b2a02df = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf62b2a02df_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40d3cbfc05fe.articles to_D_2c909fdd678bf17901678bf62b2a02df = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f40d3cbfc05fe
