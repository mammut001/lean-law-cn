-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4102c82a1146
import LeanLawCn.Corpus.Law.D_ff8081817ab22b8a017abd719e0f05c0
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf87f3b0ac3

namespace LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f4102c82a1146

/-! # 中华人民共和国进出口货物原产地条例：引用的法律后来修订过，对照当时的版本

本文件 2019-03-02 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国海关法》1 处。本文件公布时施行的是2017-11-04 公布、2017-11-05 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf87f3b0ac3`）。 -/
def then_D_ff8081817ab22b8a017abd719e0f05c0 : List Ref :=
  [{ fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国海关法》第四十三条", target := .article 43 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081817ab22b8a017abd719e0f05c0_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf87f3b0ac3.skeleton then_D_ff8081817ab22b8a017abd719e0f05c0 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081817ab22b8a017abd719e0f05c0_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4102c82a1146.articles then_D_ff8081817ab22b8a017abd719e0f05c0 = true := by decide +kernel

/-- 第43条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff8081817ab22b8a017abd719e0f05c0_a43_same : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf87f3b0ac3.articles LeanLawCn.Corpus.Law.D_ff8081817ab22b8a017abd719e0f05c0.articles 43 43 = true := by decide +kernel

end LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f4102c82a1146
