-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f410aac441307
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf88f170b31

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f410aac441307

/-! # 中华人民共和国招标投标法实施条例：引用其他法律

按目标计一共 15 处。15 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国招标投标法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf88f170b31`，2017-12-28 施行的现行文本）15 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf88f170b31 : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第三条", target := .article 3 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第六十六条", target := .article 66 },
   { fromArticle := 9, fromPara := 2, fromItem := 0, piece := 3, text := "第四条", target := .article 4 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第十二条第二款", target := .para 12 2 },
   { fromArticle := 42, fromPara := 1, fromItem := 0, piece := 1, text := "第三十三条", target := .article 33 },
   { fromArticle := 42, fromPara := 2, fromItem := 0, piece := 1, text := "第三十三条", target := .article 33 },
   { fromArticle := 46, fromPara := 1, fromItem := 0, piece := 1, text := "第三十七条第三款", target := .para 37 3 },
   { fromArticle := 47, fromPara := 1, fromItem := 0, piece := 1, text := "第三十七条第三款", target := .para 37 3 },
   { fromArticle := 63, fromPara := 1, fromItem := 0, piece := 1, text := "第五十一条", target := .article 51 },
   { fromArticle := 63, fromPara := 2, fromItem := 0, piece := 1, text := "第四十九条", target := .article 49 },
   { fromArticle := 65, fromPara := 1, fromItem := 0, piece := 1, text := "第五十条", target := .article 50 },
   { fromArticle := 67, fromPara := 1, fromItem := 0, piece := 1, text := "第五十三条", target := .article 53 },
   { fromArticle := 67, fromPara := 2, fromItem := 0, piece := 1, text := "第五十三条", target := .article 53 },
   { fromArticle := 68, fromPara := 1, fromItem := 0, piece := 1, text := "第五十四条", target := .article 54 },
   { fromArticle := 68, fromPara := 2, fromItem := 0, piece := 1, text := "第五十四条", target := .article 54 }]

/-- 《中华人民共和国招标投标法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf88f170b31_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf88f170b31.skeleton to_D_2c909fdd678bf17901678bf88f170b31 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf88f170b31_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f410aac441307.articles to_D_2c909fdd678bf17901678bf88f170b31 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f410aac441307
