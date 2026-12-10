-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4122d8d9194b
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf724bd0609

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f4122d8d9194b

/-! # 中华人民共和国个人所得税法实施条例：引用其他法律

按目标计一共 17 处。17 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国个人所得税法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf724bd0609`，2019-01-01 施行的现行文本）17 处，都找得到。其中 17 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_2c909fdd678bf17901678bf724bd0609 : List Ref :=
  [{ fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第四条第一款第二项", target := .item 4 1 2 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第四条第一款第三项", target := .item 4 1 3 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第四条第一款第四项", target := .item 4 1 4 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第四条第一款第八项", target := .item 4 1 8 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第六条第一款第一项", target := .item 6 1 1 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第六条第一款第二项、第四项、第六项", target := .item 6 1 2 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第六条第一款第二项、第四项、第六项", target := .item 6 1 4 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第六条第一款第二项、第四项、第六项", target := .item 6 1 6 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第六条第一款第三项", target := .item 6 1 3 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第六条第一款第五项", target := .item 6 1 5 },
   { fromArticle := 16, fromPara := 4, fromItem := 0, piece := 1, text := "第六条第一款第五项", target := .item 6 1 5 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "第六条第三款", target := .para 6 3 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "第七条", target := .article 7 },
   { fromArticle := 21, fromPara := 2, fromItem := 0, piece := 1, text := "第七条", target := .article 7 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "第八条第二款", target := .para 8 2 },
   { fromArticle := 26, fromPara := 1, fromItem := 0, piece := 1, text := "第十条第二款", target := .para 10 2 },
   { fromArticle := 33, fromPara := 1, fromItem := 0, piece := 1, text := "第十七条", target := .article 17 }]

/-- 《中华人民共和国个人所得税法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf724bd0609_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf724bd0609.skeleton to_D_2c909fdd678bf17901678bf724bd0609 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf724bd0609_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4122d8d9194b.articles to_D_2c909fdd678bf17901678bf724bd0609 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f4122d8d9194b
