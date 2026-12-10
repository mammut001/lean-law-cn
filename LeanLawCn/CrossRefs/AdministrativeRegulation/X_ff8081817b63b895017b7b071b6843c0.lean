-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081817b63b895017b7b071b6843c0
import LeanLawCn.Corpus.Law.D_ff8080816f3cbb3c016f4626903427fc

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8081817b63b895017b7b071b6843c0

/-! # 中华人民共和国土地管理法实施条例：引用其他法律

按目标计一共 22 处。22 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国土地管理法》（`LeanLawCn.Corpus.Law.D_ff8080816f3cbb3c016f4626903427fc`，2020-01-01 施行的现行文本）22 处，都找得到。 -/
def to_D_ff8080816f3cbb3c016f4626903427fc : List Ref :=
  [{ fromArticle := 8, fromPara := 3, fromItem := 0, piece := 1, text := "《土地管理法》第三十二条", target := .article 32 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 0, text := "《土地管理法》第五十五条", target := .article 55 },
   { fromArticle := 26, fromPara := 1, fromItem := 0, piece := 1, text := "《土地管理法》第四十五条", target := .article 45 },
   { fromArticle := 30, fromPara := 1, fromItem := 0, piece := 1, text := "《土地管理法》第四十六条", target := .article 46 },
   { fromArticle := 30, fromPara := 2, fromItem := 0, piece := 1, text := "《土地管理法》第四十五条", target := .article 45 },
   { fromArticle := 40, fromPara := 1, fromItem := 0, piece := 1, text := "《土地管理法》第六十三条", target := .article 63 },
   { fromArticle := 48, fromPara := 1, fromItem := 6, piece := 1, text := "《土地管理法》第六十八条", target := .article 68 },
   { fromArticle := 49, fromPara := 1, fromItem := 0, piece := 1, text := "《土地管理法》第七十三条", target := .article 73 },
   { fromArticle := 51, fromPara := 1, fromItem := 0, piece := 1, text := "《土地管理法》第三十七条", target := .article 37 },
   { fromArticle := 51, fromPara := 1, fromItem := 0, piece := 3, text := "《土地管理法》第七十五条", target := .article 75 },
   { fromArticle := 52, fromPara := 1, fromItem := 0, piece := 1, text := "《土地管理法》第五十七条", target := .article 57 },
   { fromArticle := 53, fromPara := 1, fromItem := 0, piece := 1, text := "《土地管理法》第六十五条", target := .article 65 },
   { fromArticle := 54, fromPara := 1, fromItem := 0, piece := 1, text := "《土地管理法》第七十四条", target := .article 74 },
   { fromArticle := 55, fromPara := 1, fromItem := 0, piece := 1, text := "《土地管理法》第七十五条", target := .article 75 },
   { fromArticle := 56, fromPara := 1, fromItem := 0, piece := 1, text := "《土地管理法》第七十六条", target := .article 76 },
   { fromArticle := 56, fromPara := 2, fromItem := 0, piece := 1, text := "《土地管理法》第七十六条", target := .article 76 },
   { fromArticle := 57, fromPara := 1, fromItem := 0, piece := 1, text := "《土地管理法》第七十七条", target := .article 77 },
   { fromArticle := 57, fromPara := 2, fromItem := 0, piece := 1, text := "《土地管理法》第七十七条", target := .article 77 },
   { fromArticle := 58, fromPara := 1, fromItem := 0, piece := 1, text := "《土地管理法》第七十四条", target := .article 74 },
   { fromArticle := 58, fromPara := 1, fromItem := 0, piece := 3, text := "第七十七条", target := .article 77 },
   { fromArticle := 59, fromPara := 1, fromItem := 0, piece := 1, text := "《土地管理法》第八十一条", target := .article 81 },
   { fromArticle := 60, fromPara := 1, fromItem := 0, piece := 1, text := "《土地管理法》第八十二条", target := .article 82 }]

/-- 《中华人民共和国土地管理法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f3cbb3c016f4626903427fc_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f3cbb3c016f4626903427fc.skeleton to_D_ff8080816f3cbb3c016f4626903427fc = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f3cbb3c016f4626903427fc_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081817b63b895017b7b071b6843c0.articles to_D_ff8080816f3cbb3c016f4626903427fc = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8081817b63b895017b7b071b6843c0
