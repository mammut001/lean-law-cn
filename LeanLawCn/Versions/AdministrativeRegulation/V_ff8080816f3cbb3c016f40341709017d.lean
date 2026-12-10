-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40341709017d
import LeanLawCn.Corpus.Law.D_ff8081817918fa9601792049b58802de
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf82ed30965

namespace LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f40341709017d

/-! # 中华人民共和国渔港水域交通安全管理条例：引用的法律后来修订过，对照当时的版本

本文件 2019-03-02 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国海上交通安全法》1 处。本文件公布时施行的是2016-11-07 公布、2016-11-07 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf82ed30965`）。 -/
def then_D_ff8081817918fa9601792049b58802de : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国海上交通安全法》第四十八条", target := .article 48 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081817918fa9601792049b58802de_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf82ed30965.skeleton then_D_ff8081817918fa9601792049b58802de = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081817918fa9601792049b58802de_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40341709017d.articles then_D_ff8081817918fa9601792049b58802de = true := by decide +kernel

/-- 第48条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081817918fa9601792049b58802de_a48_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf82ed30965.articles LeanLawCn.Corpus.Law.D_ff8081817918fa9601792049b58802de.articles 48 = true := by decide +kernel

end LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f40341709017d
