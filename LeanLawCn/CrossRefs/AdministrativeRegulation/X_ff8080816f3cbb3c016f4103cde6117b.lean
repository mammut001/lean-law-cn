-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4103cde6117b
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf5e05801ef
import LeanLawCn.Corpus.Law.D_ff8080817703add20177373df6a43e33

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f4103cde6117b

/-! # 价格违法行为行政处罚规定：引用其他法律

按目标计一共 9 处。9 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国价格法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf5e05801ef`，1998-05-01 施行的现行文本）8 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf5e05801ef : List Ref :=
  [{ fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第十四条", target := .article 14 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第十四条", target := .article 14 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第十四条", target := .article 14 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第十四条", target := .article 14 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第十四条", target := .article 14 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第三十四条第(三)项", target := .itemOfArticle 34 3 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 2, text := "第四十一条", target := .article 41 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "第十四条", target := .article 14 }]

/-- 《中华人民共和国价格法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf5e05801ef_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf5e05801ef.skeleton to_D_2c909fdd678bf17901678bf5e05801ef = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf5e05801ef_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4103cde6117b.articles to_D_2c909fdd678bf17901678bf5e05801ef = true := by decide +kernel

/-- 引用《中华人民共和国行政处罚法》（`LeanLawCn.Corpus.Law.D_ff8080817703add20177373df6a43e33`，2021-07-15 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8080817703add20177373df6a43e33 : List Ref :=
  [{ fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国行政处罚法》第二十七条", target := .article 27 }]

/-- 《中华人民共和国行政处罚法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080817703add20177373df6a43e33_found : unresolved LeanLawCn.Corpus.Law.D_ff8080817703add20177373df6a43e33.skeleton to_D_ff8080817703add20177373df6a43e33 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080817703add20177373df6a43e33_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4103cde6117b.articles to_D_ff8080817703add20177373df6a43e33 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f4103cde6117b
