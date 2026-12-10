-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.LaborContractLaw.Skeleton

namespace LeanLawCn.LaborContractLaw

/-! 劳动合同法的全部内部引用：38 处。生成器不做过滤，找不到目标的引用会让下面的 `…_unresolved` 定理编译失败。 -/

/-- 劳动合同法中的引用（38 处） -/
def refsAllArticles : List Ref :=
  [{ fromArticle := 14, fromPara := 2, fromItem := 3, piece := 1, text := "本法第三十九条", target := .article 39 },
   { fromArticle := 14, fromPara := 2, fromItem := 3, piece := 3, text := "第四十条第一项、第二项", target := .itemOfArticle 40 1 },
   { fromArticle := 14, fromPara := 2, fromItem := 3, piece := 3, text := "第四十条第一项、第二项", target := .itemOfArticle 40 2 },
   { fromArticle := 17, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 17 1 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "本法第三十九条", target := .article 39 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 3, text := "第四十条第一项、第二项", target := .itemOfArticle 40 1 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 3, text := "第四十条第一项、第二项", target := .itemOfArticle 40 2 },
   { fromArticle := 24, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 24 1 },
   { fromArticle := 25, fromPara := 1, fromItem := 0, piece := 1, text := "本法第二十二条", target := .article 22 },
   { fromArticle := 25, fromPara := 1, fromItem := 0, piece := 3, text := "第二十三条", target := .article 23 },
   { fromArticle := 38, fromPara := 1, fromItem := 5, piece := 1, text := "本法第二十六条第一款", target := .para 26 1 },
   { fromArticle := 39, fromPara := 1, fromItem := 5, piece := 1, text := "本法第二十六条第一款第一项", target := .item 26 1 1 },
   { fromArticle := 41, fromPara := 3, fromItem := 0, piece := 1, text := "本条第一款", target := .para 41 1 },
   { fromArticle := 42, fromPara := 1, fromItem := 0, piece := 1, text := "本法第四十条", target := .article 40 },
   { fromArticle := 42, fromPara := 1, fromItem := 0, piece := 3, text := "第四十一条", target := .article 41 },
   { fromArticle := 45, fromPara := 1, fromItem := 0, piece := 1, text := "本法第四十二条", target := .article 42 },
   { fromArticle := 45, fromPara := 1, fromItem := 0, piece := 3, text := "本法第四十二条第二项", target := .itemOfArticle 42 2 },
   { fromArticle := 46, fromPara := 1, fromItem := 1, piece := 1, text := "本法第三十八条", target := .article 38 },
   { fromArticle := 46, fromPara := 1, fromItem := 2, piece := 1, text := "本法第三十六条", target := .article 36 },
   { fromArticle := 46, fromPara := 1, fromItem := 3, piece := 1, text := "本法第四十条", target := .article 40 },
   { fromArticle := 46, fromPara := 1, fromItem := 4, piece := 1, text := "本法第四十一条第一款", target := .para 41 1 },
   { fromArticle := 46, fromPara := 1, fromItem := 5, piece := 1, text := "本法第四十四条第一项", target := .itemOfArticle 44 1 },
   { fromArticle := 46, fromPara := 1, fromItem := 6, piece := 1, text := "本法第四十四条第四项、第五项", target := .itemOfArticle 44 4 },
   { fromArticle := 46, fromPara := 1, fromItem := 6, piece := 1, text := "本法第四十四条第四项、第五项", target := .itemOfArticle 44 5 },
   { fromArticle := 48, fromPara := 1, fromItem := 0, piece := 1, text := "本法第八十七条", target := .article 87 },
   { fromArticle := 58, fromPara := 1, fromItem := 0, piece := 1, text := "本法第十七条", target := .article 17 },
   { fromArticle := 63, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 63 1 },
   { fromArticle := 65, fromPara := 1, fromItem := 0, piece := 1, text := "本法第三十六条", target := .article 36 },
   { fromArticle := 65, fromPara := 1, fromItem := 0, piece := 3, text := "第三十八条", target := .article 38 },
   { fromArticle := 65, fromPara := 2, fromItem := 0, piece := 1, text := "本法第三十九条", target := .article 39 },
   { fromArticle := 65, fromPara := 2, fromItem := 0, piece := 3, text := "第四十条第一项、第二项", target := .itemOfArticle 40 1 },
   { fromArticle := 65, fromPara := 2, fromItem := 0, piece := 3, text := "第四十条第一项、第二项", target := .itemOfArticle 40 2 },
   { fromArticle := 66, fromPara := 2, fromItem := 0, piece := 0, text := "前款", target := .para 66 1 },
   { fromArticle := 84, fromPara := 3, fromItem := 0, piece := 1, text := "前款", target := .para 84 2 },
   { fromArticle := 86, fromPara := 1, fromItem := 0, piece := 1, text := "本法第二十六条", target := .article 26 },
   { fromArticle := 87, fromPara := 1, fromItem := 0, piece := 1, text := "本法第四十七条", target := .article 47 },
   { fromArticle := 97, fromPara := 1, fromItem := 0, piece := 1, text := "本法第十四条第二款第三项", target := .item 14 2 3 },
   { fromArticle := 97, fromPara := 3, fromItem := 0, piece := 1, text := "本法第四十六条", target := .article 46 }]

/-- 劳动合同法的每一处引用，都指向劳动合同法中真实存在的条、款、项、编、章、节。 -/
theorem refsAllArticles_unresolved : unresolved skeleton refsAllArticles = [] := by decide +kernel

/-- 劳动合同法的每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refsAllArticles_quoted : allQuoted articles refsAllArticles = true := by decide +kernel

end LeanLawCn.LaborContractLaw
