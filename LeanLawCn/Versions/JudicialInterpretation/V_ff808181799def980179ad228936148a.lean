-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179ad228936148a
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05
import LeanLawCn.History.Law.H_ff8080816f135f46016f2169de9b1ace

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff808181799def980179ad228936148a

/-! # 最高人民法院关于审理注册商标、企业名称与在先权利冲突的民事纠纷案件若干问题的规定：引用的法律后来修订过，对照当时的版本

本文件 2020-12-29 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国民事诉讼法》3 处。本文件公布时施行的是2017-06-27 公布、2017-07-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05`）。 -/
def then_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十九条", target := .article 119 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 1, text := "第一百二十四条第（三）项", target := .itemOfArticle 124 3 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 3, text := "第一百一十九条", target := .article 119 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.skeleton then_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179ad228936148a.articles then_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 第119条：当时的全文，一字不差就是现行版本的第122条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a119_moved_a122 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 119 122 = true := by decide +kernel

/-- 第119条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a119_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 119 = true := by decide +kernel

/-- 第124条：当时的全文，一字不差就是现行版本的第127条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a124_moved_a127 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 124 127 = true := by decide +kernel

/-- 第124条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a124_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 124 = true := by decide +kernel

/-- 引用《中华人民共和国反不正当竞争法》1 处。本文件公布时施行的是2019-04-23 公布、2019-04-23 施行的版本（`LeanLawCn.History.Law.H_ff8080816f135f46016f2169de9b1ace`）。 -/
def then_D_ff808181971552b40197b1016efc5437 : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第六条第（二）项", target := .itemOfArticle 6 2 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181971552b40197b1016efc5437_found : unresolved LeanLawCn.History.Law.H_ff8080816f135f46016f2169de9b1ace.skeleton then_D_ff808181971552b40197b1016efc5437 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181971552b40197b1016efc5437_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179ad228936148a.articles then_D_ff808181971552b40197b1016efc5437 = true := by decide +kernel

/-- 第6条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181971552b40197b1016efc5437_a6_changed : changedText LeanLawCn.History.Law.H_ff8080816f135f46016f2169de9b1ace.articles LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437.articles 6 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff808181799def980179ad228936148a
