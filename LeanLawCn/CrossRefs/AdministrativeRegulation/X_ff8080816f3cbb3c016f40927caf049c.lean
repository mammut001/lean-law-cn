-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40927caf049c
import LeanLawCn.LaborContractLaw.Skeleton

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f40927caf049c

/-! # 中华人民共和国劳动合同法实施条例：引用其他法律

按目标计一共 21 处。21 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国劳动合同法》（`LeanLawCn.LaborContractLaw`，2013-07-01 施行的现行文本）21 处，都找得到。其中 21 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_LaborContractLaw : List Ref :=
  [{ fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第八十二条", target := .article 82 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 3, text := "第四十七条", target := .article 47 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第八十二条", target := .article 82 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第七条", target := .article 7 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第十四条第二款", target := .para 14 2 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第十四条第二款", target := .para 14 2 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 3, text := "第十八条", target := .article 18 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第四十四条", target := .article 44 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第二十二条第二款", target := .para 22 2 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第二十二条", target := .article 22 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "第四十条", target := .article 40 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第四十七条", target := .article 47 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "第四十七条", target := .article 47 },
   { fromArticle := 25, fromPara := 1, fromItem := 0, piece := 1, text := "第八十七条", target := .article 87 },
   { fromArticle := 26, fromPara := 1, fromItem := 0, piece := 1, text := "第三十八条", target := .article 38 },
   { fromArticle := 27, fromPara := 1, fromItem := 0, piece := 1, text := "第四十七条", target := .article 47 },
   { fromArticle := 28, fromPara := 1, fromItem := 0, piece := 1, text := "第六十七条", target := .article 67 },
   { fromArticle := 29, fromPara := 1, fromItem := 0, piece := 1, text := "第六十二条", target := .article 62 },
   { fromArticle := 31, fromPara := 1, fromItem := 0, piece := 1, text := "第四十六条", target := .article 46 },
   { fromArticle := 31, fromPara := 1, fromItem := 0, piece := 3, text := "第四十七条", target := .article 47 },
   { fromArticle := 32, fromPara := 1, fromItem := 0, piece := 1, text := "第四十八条", target := .article 48 }]

/-- 《中华人民共和国劳动合同法》现行文本里，这些目标都找得到。 -/
theorem to_LaborContractLaw_found : unresolved LeanLawCn.LaborContractLaw.skeleton to_LaborContractLaw = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_LaborContractLaw_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40927caf049c.articles to_LaborContractLaw = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f40927caf049c
