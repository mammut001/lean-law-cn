-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff80808176d5cbce0176d73e21ac03db
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f212401b317cc

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff80808176d5cbce0176d73e21ac03db

/-! # 中华人民共和国预算法实施条例：引用其他法律

按目标计一共 22 处。22 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国预算法》（`LeanLawCn.Corpus.Law.D_ff8080816f135f46016f212401b317cc`，2018-12-29 施行的现行文本）22 处，都找得到。 -/
def to_D_ff8080816f135f46016f212401b317cc : List Ref :=
  [{ fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第六条第二款", target := .para 6 2 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第十五条", target := .article 15 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第十六条第二款", target := .para 16 2 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第十六条第三款", target := .para 16 3 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第二十七条第一款", target := .para 27 1 },
   { fromArticle := 12, fromPara := 2, fromItem := 0, piece := 1, text := "第二十七条第一款", target := .para 27 1 },
   { fromArticle := 12, fromPara := 3, fromItem := 0, piece := 1, text := "第二十七条第一款", target := .para 27 1 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "第三十一条", target := .article 31 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "第三十二条第一款", target := .para 32 1 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "第三十二条第三款", target := .para 32 3 },
   { fromArticle := 42, fromPara := 1, fromItem := 0, piece := 1, text := "第三十四条第二款", target := .para 34 2 },
   { fromArticle := 44, fromPara := 1, fromItem := 0, piece := 1, text := "第三十五条第二款", target := .para 35 2 },
   { fromArticle := 50, fromPara := 1, fromItem := 0, piece := 1, text := "第四十二条第一款", target := .para 42 1 },
   { fromArticle := 50, fromPara := 2, fromItem := 0, piece := 1, text := "第四十二条第一款", target := .para 42 1 },
   { fromArticle := 52, fromPara := 1, fromItem := 0, piece := 1, text := "第五十六条第二款", target := .para 56 2 },
   { fromArticle := 57, fromPara := 1, fromItem := 1, piece := 1, text := "第五十四条", target := .article 54 },
   { fromArticle := 78, fromPara := 1, fromItem := 0, piece := 1, text := "第六十六条第一款", target := .para 66 1 },
   { fromArticle := 78, fromPara := 2, fromItem := 0, piece := 1, text := "第六十六条第三款", target := .para 66 3 },
   { fromArticle := 78, fromPara := 4, fromItem := 0, piece := 1, text := "第六十六条第三款", target := .para 66 3 },
   { fromArticle := 80, fromPara := 1, fromItem := 0, piece := 1, text := "第七十四条", target := .article 74 },
   { fromArticle := 93, fromPara := 1, fromItem := 0, piece := 1, text := "第九十三条第六项", target := .itemOfArticle 93 6 },
   { fromArticle := 95, fromPara := 1, fromItem := 0, piece := 1, text := "第九十七条", target := .article 97 }]

/-- 《中华人民共和国预算法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f135f46016f212401b317cc_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f135f46016f212401b317cc.skeleton to_D_ff8080816f135f46016f212401b317cc = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f135f46016f212401b317cc_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff80808176d5cbce0176d73e21ac03db.articles to_D_ff8080816f135f46016f212401b317cc = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff80808176d5cbce0176d73e21ac03db
