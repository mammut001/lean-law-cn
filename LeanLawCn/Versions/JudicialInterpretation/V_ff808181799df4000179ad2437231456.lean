-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179ad2437231456
import LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf66c9d03e3

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff808181799df4000179ad2437231456

/-! # 最高人民法院关于审理专利纠纷案件适用法律问题的若干规定：引用的法律后来修订过，对照当时的版本

本文件 2020-12-29 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国专利法》1 处。本文件公布时施行的是2008-12-27 公布、2009-10-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf66c9d03e3`）。 -/
def then_D_ff808081752b7d430175e4651cbd1547 : List Ref :=
  [{ fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第六十五条第二款", target := .para 65 2 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808081752b7d430175e4651cbd1547_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf66c9d03e3.skeleton then_D_ff808081752b7d430175e4651cbd1547 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808081752b7d430175e4651cbd1547_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179ad2437231456.articles then_D_ff808081752b7d430175e4651cbd1547 = true := by decide +kernel

/-- 第65条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808081752b7d430175e4651cbd1547_a65_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf66c9d03e3.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547.articles 65 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff808181799df4000179ad2437231456
