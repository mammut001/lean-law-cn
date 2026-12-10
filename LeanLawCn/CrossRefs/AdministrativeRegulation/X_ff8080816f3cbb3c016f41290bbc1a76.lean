-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f41290bbc1a76
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf77e170753

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f41290bbc1a76

/-! # 中华人民共和国政府采购法实施条例：引用其他法律

按目标计一共 27 处。27 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国政府采购法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf77e170753`，2014-08-31 施行的现行文本）27 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf77e170753 : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第二条", target := .article 2 },
   { fromArticle := 2, fromPara := 4, fromItem := 0, piece := 1, text := "第二条", target := .article 2 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第二十条", target := .article 20 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第二十二条第一款", target := .para 22 1 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "第二十二条第一款第五项", target := .item 22 1 5 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "第二十九条", target := .article 29 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 3, text := "第三十条", target := .article 30 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 5, text := "第三十一条", target := .article 31 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 7, text := "第三十二条", target := .article 32 },
   { fromArticle := 26, fromPara := 1, fromItem := 0, piece := 1, text := "第三十条第三项", target := .itemOfArticle 30 3 },
   { fromArticle := 27, fromPara := 1, fromItem := 0, piece := 1, text := "第三十一条第一项", target := .itemOfArticle 31 1 },
   { fromArticle := 37, fromPara := 1, fromItem := 0, piece := 1, text := "第三十八条第五项", target := .itemOfArticle 38 5 },
   { fromArticle := 37, fromPara := 1, fromItem := 0, piece := 3, text := "第四十条第四项", target := .itemOfArticle 40 4 },
   { fromArticle := 38, fromPara := 1, fromItem := 0, piece := 1, text := "第三十一条第一项", target := .itemOfArticle 31 1 },
   { fromArticle := 46, fromPara := 1, fromItem := 0, piece := 1, text := "第四十二条", target := .article 42 },
   { fromArticle := 53, fromPara := 1, fromItem := 0, piece := 1, text := "第五十二条", target := .article 52 },
   { fromArticle := 59, fromPara := 1, fromItem := 0, piece := 1, text := "第六十三条", target := .article 63 },
   { fromArticle := 60, fromPara := 1, fromItem := 0, piece := 1, text := "第六十六条", target := .article 66 },
   { fromArticle := 66, fromPara := 1, fromItem := 0, piece := 1, text := "第七十一条", target := .article 71 },
   { fromArticle := 66, fromPara := 2, fromItem := 0, piece := 1, text := "第七十二条", target := .article 72 },
   { fromArticle := 68, fromPara := 1, fromItem := 0, piece := 1, text := "第七十一条", target := .article 71 },
   { fromArticle := 68, fromPara := 1, fromItem := 0, piece := 3, text := "第七十八条", target := .article 78 },
   { fromArticle := 71, fromPara := 1, fromItem := 0, piece := 1, text := "第七十一条", target := .article 71 },
   { fromArticle := 71, fromPara := 1, fromItem := 0, piece := 3, text := "第七十二条", target := .article 72 },
   { fromArticle := 72, fromPara := 1, fromItem := 0, piece := 1, text := "第七十七条第一款", target := .para 77 1 },
   { fromArticle := 74, fromPara := 1, fromItem := 0, piece := 1, text := "第七十七条第一款", target := .para 77 1 },
   { fromArticle := 74, fromPara := 1, fromItem := 0, piece := 3, text := "第七十二条", target := .article 72 }]

/-- 《中华人民共和国政府采购法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf77e170753_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf77e170753.skeleton to_D_2c909fdd678bf17901678bf77e170753 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf77e170753_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f41290bbc1a76.articles to_D_2c909fdd678bf17901678bf77e170753 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f41290bbc1a76
