-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081818d736e08018dcf85118904b2
import LeanLawCn.Corpus.Law.D_ff80808172b5f24f0172e4ef05e218d4

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8081818d736e08018dcf85118904b2

/-! # 中华人民共和国档案法实施条例：引用其他法律

按目标计一共 11 处。11 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国档案法》（`LeanLawCn.Corpus.Law.D_ff80808172b5f24f0172e4ef05e218d4`，2021-01-01 施行的现行文本）11 处，都找得到。 -/
def to_D_ff80808172b5f24f0172e4ef05e218d4 : List Ref :=
  [{ fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "《档案法》第八条第一款", target := .para 8 1 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "《档案法》第八条第二款", target := .para 8 2 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "《档案法》第八条第三款", target := .para 8 3 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "《档案法》第九条第一款", target := .para 9 1 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "《档案法》第十条", target := .article 10 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "《档案法》第十三条", target := .article 13 },
   { fromArticle := 27, fromPara := 2, fromItem := 0, piece := 3, text := "《档案法》第二十五条", target := .article 25 },
   { fromArticle := 28, fromPara := 1, fromItem := 0, piece := 1, text := "《档案法》第二十四条", target := .article 24 },
   { fromArticle := 31, fromPara := 1, fromItem := 0, piece := 1, text := "《档案法》第二十七条", target := .article 27 },
   { fromArticle := 35, fromPara := 1, fromItem := 0, piece := 0, text := "《档案法》第三十二条", target := .article 32 },
   { fromArticle := 40, fromPara := 3, fromItem := 0, piece := 3, text := "《档案法》第十五条第二款", target := .para 15 2 }]

/-- 《中华人民共和国档案法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff80808172b5f24f0172e4ef05e218d4_found : unresolved LeanLawCn.Corpus.Law.D_ff80808172b5f24f0172e4ef05e218d4.skeleton to_D_ff80808172b5f24f0172e4ef05e218d4 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff80808172b5f24f0172e4ef05e218d4_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081818d736e08018dcf85118904b2.articles to_D_ff80808172b5f24f0172e4ef05e218d4 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8081818d736e08018dcf85118904b2
