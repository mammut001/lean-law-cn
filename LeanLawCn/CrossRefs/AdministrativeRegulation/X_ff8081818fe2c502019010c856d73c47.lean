-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081818fe2c502019010c856d73c47
import LeanLawCn.Corpus.Law.D_ff80808172b5f24f0172e4dc755418c0

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8081818fe2c502019010c856d73c47

/-! # 国有企业管理人员处分条例：引用其他法律

按目标计一共 14 处。14 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国公职人员政务处分法》（`LeanLawCn.Corpus.Law.D_ff80808172b5f24f0172e4dc755418c0`，2020-07-01 施行的现行文本）14 处，都找得到。 -/
def to_D_ff80808172b5f24f0172e4dc755418c0 : List Ref :=
  [{ fromArticle := 2, fromPara := 2, fromItem := 0, piece := 1, text := "第二章", target := .chapter 1 2 },
   { fromArticle := 2, fromPara := 2, fromItem := 0, piece := 3, text := "第三章", target := .chapter 1 3 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第二十八条", target := .article 28 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "第三十条", target := .article 30 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "第三十三条", target := .article 33 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "第三十五条", target := .article 35 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "第三十六条", target := .article 36 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第三十八条", target := .article 38 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "第三十九条", target := .article 39 },
   { fromArticle := 24, fromPara := 1, fromItem := 0, piece := 1, text := "第三十九条", target := .article 39 },
   { fromArticle := 25, fromPara := 1, fromItem := 0, piece := 1, text := "第三十九条", target := .article 39 },
   { fromArticle := 46, fromPara := 1, fromItem := 0, piece := 1, text := "第六十一条", target := .article 61 },
   { fromArticle := 46, fromPara := 1, fromItem := 0, piece := 3, text := "第六十三条", target := .article 63 },
   { fromArticle := 47, fromPara := 1, fromItem := 0, piece := 1, text := "第六十二条", target := .article 62 }]

/-- 《中华人民共和国公职人员政务处分法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff80808172b5f24f0172e4dc755418c0_found : unresolved LeanLawCn.Corpus.Law.D_ff80808172b5f24f0172e4dc755418c0.skeleton to_D_ff80808172b5f24f0172e4dc755418c0 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff80808172b5f24f0172e4dc755418c0_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081818fe2c502019010c856d73c47.articles to_D_ff80808172b5f24f0172e4dc755418c0 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8081818fe2c502019010c856d73c47
