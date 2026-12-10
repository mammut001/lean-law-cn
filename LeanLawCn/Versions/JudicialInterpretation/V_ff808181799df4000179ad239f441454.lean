-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179ad239f441454
import LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf70bc70587

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff808181799df4000179ad239f441454

/-! # 最高人民法院关于审理著作权民事纠纷案件适用法律若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2020-12-29 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国著作权法》4 处。本文件公布时施行的是2010-02-26 公布、2010-04-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf70bc70587`）。 -/
def then_D_ff808081752b7d430175e4766bab1557 : List Ref :=
  [{ fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第十五条第二款", target := .para 15 2 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第三十三条第二款", target := .para 33 2 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "第二十二条第（十）项", target := .itemOfArticle 22 10 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "第四十八条第（一）项", target := .itemOfArticle 48 1 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808081752b7d430175e4766bab1557_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf70bc70587.skeleton then_D_ff808081752b7d430175e4766bab1557 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808081752b7d430175e4766bab1557_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179ad239f441454.articles then_D_ff808081752b7d430175e4766bab1557 = true := by decide +kernel

/-- 第15条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808081752b7d430175e4766bab1557_a15_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf70bc70587.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557.articles 15 = true := by decide +kernel

/-- 第33条：当时的全文，一字不差就是现行版本的第35条。 -/
theorem D_ff808081752b7d430175e4766bab1557_a33_moved_a35 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf70bc70587.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557.articles 33 35 = true := by decide +kernel

/-- 第33条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808081752b7d430175e4766bab1557_a33_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf70bc70587.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557.articles 33 = true := by decide +kernel

/-- 第22条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808081752b7d430175e4766bab1557_a22_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf70bc70587.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557.articles 22 = true := by decide +kernel

/-- 第48条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808081752b7d430175e4766bab1557_a48_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf70bc70587.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557.articles 48 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff808181799df4000179ad239f441454
