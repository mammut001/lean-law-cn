-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbebb517021c
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffbebb517021c

/-! # 最高人民法院、最高人民检察院关于适用犯罪嫌疑人、被告人逃匿、死亡案件违法所得没收程序若干问题的规定：引用的法律后来修订过，对照当时的版本

本文件 2017-01-04 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑事诉讼法》8 处。本文件公布时施行的是2012-03-14 公布、2013-01-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b`）。 -/
def then_D_ff8080816f135f46016f1d1b81b01351 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十条第一款", target := .para 280 1 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十条第一款", target := .para 280 1 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十条第一款", target := .para 280 1 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十条第一款", target := .para 280 1 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十条第一款", target := .para 280 1 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第二百八十一条第三款", target := .para 281 3 },
   { fromArticle := 7, fromPara := 2, fromItem := 0, piece := 1, text := "第二百八十一条第二款", target := .para 281 2 },
   { fromArticle := 7, fromPara := 2, fromItem := 0, piece := 3, text := "第二百八十二条第二款", target := .para 282 2 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8080816f135f46016f1d1b81b01351_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b.skeleton then_D_ff8080816f135f46016f1d1b81b01351 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8080816f135f46016f1d1b81b01351_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbebb517021c.articles then_D_ff8080816f135f46016f1d1b81b01351 = true := by decide +kernel

/-- 第280条：当时的全文，一字不差就是现行版本的第298条。 -/
theorem D_ff8080816f135f46016f1d1b81b01351_a280_moved_a298 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.articles 280 298 = true := by decide +kernel

/-- 第280条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8080816f135f46016f1d1b81b01351_a280_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.articles 280 = true := by decide +kernel

/-- 第281条：当时的全文，一字不差就是现行版本的第299条。 -/
theorem D_ff8080816f135f46016f1d1b81b01351_a281_moved_a299 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.articles 281 299 = true := by decide +kernel

/-- 第281条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8080816f135f46016f1d1b81b01351_a281_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.articles 281 = true := by decide +kernel

/-- 第282条：当时的全文，一字不差就是现行版本的第300条。 -/
theorem D_ff8080816f135f46016f1d1b81b01351_a282_moved_a300 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.articles 282 300 = true := by decide +kernel

/-- 第282条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8080816f135f46016f1d1b81b01351_a282_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf73b09063b.articles LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.articles 282 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffbbe41015ffbebb517021c
