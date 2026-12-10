-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbef49e10245
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d6dfd7614d3
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffbef49e10245

/-! # 最高人民法院、最高人民检察院关于办理生产、销售伪劣商品刑事案件具体应用法律若干问题的解释：引用其他法律

按目标计一共 15 处。15 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国刑法》（`LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92`，2021-03-01 施行的现行文本）14 处，都找得到。其中 14 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十条", target := .article 140 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 1, text := "第一百四十条", target := .article 140 },
   { fromArticle := 1, fromPara := 3, fromItem := 0, piece := 1, text := "第一百四十条", target := .article 140 },
   { fromArticle := 1, fromPara := 4, fromItem := 0, piece := 1, text := "第一百四十条", target := .article 140 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十条", target := .article 140 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 3, text := "第一百四十九条", target := .article 149 },
   { fromArticle := 2, fromPara := 2, fromItem := 0, piece := 1, text := "第一百四十条", target := .article 140 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十一条", target := .article 141 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十三条", target := .article 143 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十四条", target := .article 144 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十五条", target := .article 145 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十七条", target := .article 147 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第四百一十四条", target := .article 414 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第一百四十条至第一百四十八条", target := .articleRange 140 148 }]

/-- 《中华人民共和国刑法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.skeleton to_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbef49e10245.articles to_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 引用《中华人民共和国产品质量法》（`LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d6dfd7614d3`，2018-12-29 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8080816f135f46016f1d6dfd7614d3 : List Ref :=
  [{ fromArticle := 1, fromPara := 4, fromItem := 0, piece := 3, text := "《中华人民共和国产品质量法》第二十六条第二款", target := .para 26 2 }]

/-- 《中华人民共和国产品质量法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f135f46016f1d6dfd7614d3_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d6dfd7614d3.skeleton to_D_ff8080816f135f46016f1d6dfd7614d3 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f135f46016f1d6dfd7614d3_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbef49e10245.articles to_D_ff8080816f135f46016f1d6dfd7614d3 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffbef49e10245
