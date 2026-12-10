-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40e624ce09f0
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf6a98a04dd

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f40e624ce09f0

/-! # 中华人民共和国集会游行示威法实施条例：引用其他法律

按目标计一共 12 处。12 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国集会游行示威法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf6a98a04dd`，2009-08-27 施行的现行文本）12 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf6a98a04dd : List Ref :=
  [{ fromArticle := 3, fromPara := 1, fromItem := 0, piece := 0, text := "《集会游行示威法》第二条", target := .article 2 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 0, text := "《集会游行示威法》第五条", target := .article 5 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "《集会游行示威法》第七条第二款", target := .para 7 2 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "《集会游行示威法》第十五条", target := .article 15 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 0, text := "《集会游行示威法》第二十三条", target := .article 23 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "《集会游行示威法》第二十七条", target := .article 27 },
   { fromArticle := 25, fromPara := 1, fromItem := 0, piece := 1, text := "《集会游行示威法》第二十九条", target := .article 29 },
   { fromArticle := 25, fromPara := 1, fromItem := 0, piece := 3, text := "第三十条", target := .article 30 },
   { fromArticle := 26, fromPara := 1, fromItem := 0, piece := 1, text := "《集会游行示威法》第三十三条", target := .article 33 },
   { fromArticle := 27, fromPara := 1, fromItem := 0, piece := 1, text := "《集会游行示威法》第二十八条", target := .article 28 },
   { fromArticle := 27, fromPara := 1, fromItem := 0, piece := 3, text := "第三十条", target := .article 30 },
   { fromArticle := 28, fromPara := 1, fromItem := 0, piece := 1, text := "《集会游行示威法》第二十七条", target := .article 27 }]

/-- 《中华人民共和国集会游行示威法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf6a98a04dd_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf6a98a04dd.skeleton to_D_2c909fdd678bf17901678bf6a98a04dd = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf6a98a04dd_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40e624ce09f0.articles to_D_2c909fdd678bf17901678bf6a98a04dd = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f40e624ce09f0
