-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081818a22132f018a6e37e7092325
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7c3830807

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8081818a22132f018a6e37e7092325

/-! # 中华人民共和国烟草专卖法实施条例：引用其他法律

按目标计一共 5 处。5 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国烟草专卖法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7c3830807`，2015-04-24 施行的现行文本）5 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf7c3830807 : List Ref :=
  [{ fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "《烟草专卖法》第四条", target := .article 4 },
   { fromArticle := 51, fromPara := 1, fromItem := 0, piece := 1, text := "《烟草专卖法》第二十八条", target := .article 28 },
   { fromArticle := 52, fromPara := 1, fromItem := 0, piece := 1, text := "《烟草专卖法》第二十九条", target := .article 29 },
   { fromArticle := 53, fromPara := 1, fromItem := 0, piece := 1, text := "《烟草专卖法》第三十条", target := .article 30 },
   { fromArticle := 54, fromPara := 1, fromItem := 0, piece := 1, text := "《烟草专卖法》第三十一条", target := .article 31 }]

/-- 《中华人民共和国烟草专卖法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf7c3830807_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7c3830807.skeleton to_D_2c909fdd678bf17901678bf7c3830807 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf7c3830807_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081818a22132f018a6e37e7092325.articles to_D_2c909fdd678bf17901678bf7c3830807 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8081818a22132f018a6e37e7092325
