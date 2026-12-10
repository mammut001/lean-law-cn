-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40db64700798
import LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f40db64700798

/-! # 中华人民共和国食品安全法实施条例：引用其他法律

按目标计一共 28 处。28 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国食品安全法》（`LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3`，2025-12-01 施行的现行文本）28 处，都找得到。其中 28 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_7b5a76d0461745a08d3f964916b87ef3 : List Ref :=
  [{ fromArticle := 7, fromPara := 2, fromItem := 0, piece := 1, text := "第六十三条", target := .article 63 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第二十九条", target := .article 29 },
   { fromArticle := 28, fromPara := 1, fromItem := 0, piece := 1, text := "第四十七条", target := .article 47 },
   { fromArticle := 29, fromPara := 2, fromItem := 0, piece := 1, text := "第六十三条第三款", target := .para 63 3 },
   { fromArticle := 41, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十一条", target := .article 111 },
   { fromArticle := 42, fromPara := 1, fromItem := 0, piece := 1, text := "第八十八条", target := .article 88 },
   { fromArticle := 47, fromPara := 1, fromItem := 0, piece := 1, text := "第九十三条", target := .article 93 },
   { fromArticle := 47, fromPara := 2, fromItem := 0, piece := 1, text := "第九十三条", target := .article 93 },
   { fromArticle := 49, fromPara := 1, fromItem := 0, piece := 1, text := "第九十四条第三款", target := .para 94 3 },
   { fromArticle := 57, fromPara := 1, fromItem := 0, piece := 1, text := "第一百零五条", target := .article 105 },
   { fromArticle := 61, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十条", target := .article 110 },
   { fromArticle := 67, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十三条至第一百二十六条", target := .articleRange 123 126 },
   { fromArticle := 67, fromPara := 1, fromItem := 0, piece := 3, text := "第一百三十二条", target := .article 132 },
   { fromArticle := 68, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十五条第一款", target := .para 125 1 },
   { fromArticle := 69, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十六条第一款", target := .para 126 1 },
   { fromArticle := 70, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十五条第一款", target := .para 125 1 },
   { fromArticle := 70, fromPara := 1, fromItem := 0, piece := 3, text := "第一百二十六条", target := .article 126 },
   { fromArticle := 70, fromPara := 1, fromItem := 0, piece := 5, text := "第三十三条第一款第五项、第七项", target := .item 33 1 5 },
   { fromArticle := 70, fromPara := 1, fromItem := 0, piece := 5, text := "第三十三条第一款第五项、第七项", target := .item 33 1 7 },
   { fromArticle := 70, fromPara := 1, fromItem := 0, piece := 7, text := "第一百二十六条第一款", target := .para 126 1 },
   { fromArticle := 71, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十六条第一款", target := .para 126 1 },
   { fromArticle := 73, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十条第五款", target := .para 140 5 },
   { fromArticle := 75, fromPara := 2, fromItem := 0, piece := 1, text := "第一百二十五条第二款", target := .para 125 2 },
   { fromArticle := 76, fromPara := 1, fromItem := 0, piece := 1, text := "第六十三条第一款", target := .para 63 1 },
   { fromArticle := 76, fromPara := 1, fromItem := 0, piece := 3, text := "第二款", target := .para 63 2 },
   { fromArticle := 77, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十三条", target := .article 123 },
   { fromArticle := 83, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十条第一款", target := .para 120 1 },
   { fromArticle := 84, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十五条", target := .article 145 }]

/-- 《中华人民共和国食品安全法》现行文本里，这些目标都找得到。 -/
theorem to_D_7b5a76d0461745a08d3f964916b87ef3_found : unresolved LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.skeleton to_D_7b5a76d0461745a08d3f964916b87ef3 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_7b5a76d0461745a08d3f964916b87ef3_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40db64700798.articles to_D_7b5a76d0461745a08d3f964916b87ef3 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f40db64700798
