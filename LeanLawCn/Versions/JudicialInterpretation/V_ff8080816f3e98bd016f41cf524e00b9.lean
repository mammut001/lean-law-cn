-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8080816f3e98bd016f41cf524e00b9
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_xingfa20171104

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff8080816f3e98bd016f41cf524e00b9

/-! # 最高人民法院 最高人民检察院关于办理操纵证券、期货市场刑事案件适用法律若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2019-06-27 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》18 处。本文件公布时施行的是2017-11-04 公布、2017-11-04 施行的版本（`LeanLawCn.History.Law.H_xingfa20171104`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一百八十二条第一款第四项", target := .item 182 1 4 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第一百八十二条第一款", target := .para 182 1 },
   { fromArticle := 2, fromPara := 1, fromItem := 1, piece := 1, text := "第一百八十二条第一款第一项", target := .item 182 1 1 },
   { fromArticle := 2, fromPara := 1, fromItem := 2, piece := 1, text := "第一百八十二条第一款第二项、第三项", target := .item 182 1 2 },
   { fromArticle := 2, fromPara := 1, fromItem := 2, piece := 1, text := "第一百八十二条第一款第二项、第三项", target := .item 182 1 3 },
   { fromArticle := 2, fromPara := 1, fromItem := 4, piece := 1, text := "第一百八十二条第一款第一项", target := .item 182 1 1 },
   { fromArticle := 2, fromPara := 1, fromItem := 5, piece := 1, text := "第一百八十二条第一款第二项、第三项", target := .item 182 1 2 },
   { fromArticle := 2, fromPara := 1, fromItem := 5, piece := 1, text := "第一百八十二条第一款第二项、第三项", target := .item 182 1 3 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第一百八十二条第一款", target := .para 182 1 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第一百八十二条第一款", target := .para 182 1 },
   { fromArticle := 4, fromPara := 1, fromItem := 1, piece := 1, text := "第一百八十二条第一款第一项", target := .item 182 1 1 },
   { fromArticle := 4, fromPara := 1, fromItem := 2, piece := 1, text := "第一百八十二条第一款第二项、第三项", target := .item 182 1 2 },
   { fromArticle := 4, fromPara := 1, fromItem := 2, piece := 1, text := "第一百八十二条第一款第二项、第三项", target := .item 182 1 3 },
   { fromArticle := 4, fromPara := 1, fromItem := 4, piece := 1, text := "第一百八十二条第一款第一项", target := .item 182 1 1 },
   { fromArticle := 4, fromPara := 1, fromItem := 5, piece := 1, text := "第一百八十二条第一款第二项、第三项", target := .item 182 1 2 },
   { fromArticle := 4, fromPara := 1, fromItem := 5, piece := 1, text := "第一百八十二条第一款第二项、第三项", target := .item 182 1 3 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第一百八十二条", target := .article 182 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第一百八十二条第一款", target := .para 182 1 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa20171104.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8080816f3e98bd016f41cf524e00b9.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第182条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a182_changed : changedText LeanLawCn.History.Law.H_xingfa20171104.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 182 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff8080816f3e98bd016f41cf524e00b9
