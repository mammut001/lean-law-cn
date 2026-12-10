-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf88aa10aeb
import LeanLawCn.Corpus.Law.D_ff8081817ab231eb017abd617ef70519
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7201d05ff

namespace LeanLawCn.Versions.Law.V_2c909fdd678bf17901678bf88aa10aeb

/-! # 中华人民共和国公路法：引用的法律后来修订过，对照当时的版本

本文件 2017-11-04 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国道路交通安全法》1 处。本文件公布时施行的是2011-04-22 公布、2011-05-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7201d05ff`）。 -/
def then_D_ff8081817ab231eb017abd617ef70519 : List Ref :=
  [{ fromArticle := 83, fromPara := 2, fromItem := 0, piece := 1, text := "《中华人民共和国道路交通安全法》第九十九条", target := .article 99 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081817ab231eb017abd617ef70519_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7201d05ff.skeleton then_D_ff8081817ab231eb017abd617ef70519 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081817ab231eb017abd617ef70519_quoted : allQuoted LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf88aa10aeb.articles then_D_ff8081817ab231eb017abd617ef70519 = true := by decide +kernel

/-- 第99条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff8081817ab231eb017abd617ef70519_a99_same : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7201d05ff.articles LeanLawCn.Corpus.Law.D_ff8081817ab231eb017abd617ef70519.articles 99 99 = true := by decide +kernel

end LeanLawCn.Versions.Law.V_2c909fdd678bf17901678bf88aa10aeb
