-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081819c230ff2019c2b63faec40bf
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f219a9e101bba
import LeanLawCn.Corpus.Law.D_ff8080816f3cbb3c016f46242d6127ed

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8081819c230ff2019c2b63faec40bf

/-! # 中华人民共和国药品管理法实施条例：引用其他法律

按目标计一共 18 处。18 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国药品管理法》（`LeanLawCn.Corpus.Law.D_ff8080816f3cbb3c016f46242d6127ed`，2019-12-01 施行的现行文本）17 处，都找得到。 -/
def to_D_ff8080816f3cbb3c016f46242d6127ed : List Ref :=
  [{ fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第十九条第一款", target := .para 19 1 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第二十五条", target := .article 25 },
   { fromArticle := 25, fromPara := 1, fromItem := 0, piece := 1, text := "第三十八条", target := .article 38 },
   { fromArticle := 30, fromPara := 1, fromItem := 0, piece := 1, text := "第四十二条", target := .article 42 },
   { fromArticle := 42, fromPara := 1, fromItem := 0, piece := 1, text := "第五十二条", target := .article 52 },
   { fromArticle := 54, fromPara := 1, fromItem := 0, piece := 1, text := "第七十五条第一款", target := .para 75 1 },
   { fromArticle := 70, fromPara := 1, fromItem := 0, piece := 1, text := "第九十九条第三款", target := .para 99 3 },
   { fromArticle := 71, fromPara := 1, fromItem := 0, piece := 1, text := "第九十八条第二款第二项", target := .item 98 2 2 },
   { fromArticle := 72, fromPara := 1, fromItem := 0, piece := 1, text := "第九十八条第二款第四项", target := .item 98 2 4 },
   { fromArticle := 72, fromPara := 1, fromItem := 0, piece := 3, text := "第九十八条第三款第三项至第五项", target := .item 98 3 3 },
   { fromArticle := 72, fromPara := 1, fromItem := 0, piece := 3, text := "第九十八条第三款第三项至第五项", target := .item 98 3 4 },
   { fromArticle := 72, fromPara := 1, fromItem := 0, piece := 3, text := "第九十八条第三款第三项至第五项", target := .item 98 3 5 },
   { fromArticle := 72, fromPara := 1, fromItem := 0, piece := 5, text := "第九十八条第二款", target := .para 98 2 },
   { fromArticle := 72, fromPara := 1, fromItem := 0, piece := 7, text := "第三款", target := .para 98 3 },
   { fromArticle := 81, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十九条", target := .article 129 },
   { fromArticle := 81, fromPara := 1, fromItem := 0, piece := 3, text := "第一百三十九条", target := .article 139 },
   { fromArticle := 82, fromPara := 2, fromItem := 0, piece := 1, text := "第一百二十六条", target := .article 126 }]

/-- 《中华人民共和国药品管理法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f3cbb3c016f46242d6127ed_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f3cbb3c016f46242d6127ed.skeleton to_D_ff8080816f3cbb3c016f46242d6127ed = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f3cbb3c016f46242d6127ed_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081819c230ff2019c2b63faec40bf.articles to_D_ff8080816f3cbb3c016f46242d6127ed = true := by decide +kernel

/-- 引用《中华人民共和国疫苗管理法》（`LeanLawCn.Corpus.Law.D_ff8080816f135f46016f219a9e101bba`，2019-12-01 施行的现行文本）1 处，都找得到。 -/
def to_D_ff8080816f135f46016f219a9e101bba : List Ref :=
  [{ fromArticle := 30, fromPara := 1, fromItem := 0, piece := 3, text := "《中华人民共和国疫苗管理法》（以下简称疫苗管理法）第二十二条第三款", target := .para 22 3 }]

/-- 《中华人民共和国疫苗管理法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f135f46016f219a9e101bba_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f135f46016f219a9e101bba.skeleton to_D_ff8080816f135f46016f219a9e101bba = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f135f46016f219a9e101bba_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081819c230ff2019c2b63faec40bf.articles to_D_ff8080816f135f46016f219a9e101bba = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8081819c230ff2019c2b63faec40bf
