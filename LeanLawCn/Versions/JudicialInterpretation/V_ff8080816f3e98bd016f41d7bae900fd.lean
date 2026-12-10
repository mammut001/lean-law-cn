-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8080816f3e98bd016f41d7bae900fd
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_xingfa20171104

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff8080816f3e98bd016f41d7bae900fd

/-! # 最高人民法院 最高人民检察院关于办理非法从事资金支付结算业务、非法买卖外汇刑事案件适用法律若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2019-01-31 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》4 处。本文件公布时施行的是2017-11-04 公布、2017-11-04 施行的版本（`LeanLawCn.History.Law.H_xingfa20171104`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十五条第三项", target := .itemOfArticle 225 3 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第二百二十五条第四项", target := .itemOfArticle 225 4 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十条之一", target := .article ⟨120, 1⟩ },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 3, text := "第一百九十一条", target := .article 191 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa20171104.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8080816f3e98bd016f41d7bae900fd.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第225条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a225_same : sameText LeanLawCn.History.Law.H_xingfa20171104.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 225 225 = true := by decide +kernel

/-- 第120条之1：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a120_1_same : sameText LeanLawCn.History.Law.H_xingfa20171104.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles ⟨120, 1⟩ ⟨120, 1⟩ = true := by decide +kernel

/-- 第191条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181796a636a0179822a19640c92_a191_changed : changedText LeanLawCn.History.Law.H_xingfa20171104.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 191 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff8080816f3e98bd016f41d7bae900fd
