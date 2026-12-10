-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f20df64ec16c5
import LeanLawCn.Corpus.Law.D_ff8081817ab22b8a017abd777cdc05d8
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7fc85089d

namespace LeanLawCn.Versions.Law.V_ff8080816f135f46016f20df64ec16c5

/-! # 中华人民共和国高等教育法：引用的法律后来修订过，对照当时的版本

本文件 2018-12-29 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国教育法》1 处。本文件公布时施行的是2015-12-27 公布、2016-06-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7fc85089d`）。 -/
def then_D_ff8081817ab22b8a017abd777cdc05d8 : List Ref :=
  [{ fromArticle := 60, fromPara := 2, fromItem := 0, piece := 1, text := "第五十六条", target := .article 56 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081817ab22b8a017abd777cdc05d8_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7fc85089d.skeleton then_D_ff8081817ab22b8a017abd777cdc05d8 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081817ab22b8a017abd777cdc05d8_quoted : allQuoted LeanLawCn.Corpus.Law.D_ff8080816f135f46016f20df64ec16c5.articles then_D_ff8081817ab22b8a017abd777cdc05d8 = true := by decide +kernel

/-- 第56条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff8081817ab22b8a017abd777cdc05d8_a56_same : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7fc85089d.articles LeanLawCn.Corpus.Law.D_ff8081817ab22b8a017abd777cdc05d8.articles 56 56 = true := by decide +kernel

end LeanLawCn.Versions.Law.V_ff8080816f135f46016f20df64ec16c5
