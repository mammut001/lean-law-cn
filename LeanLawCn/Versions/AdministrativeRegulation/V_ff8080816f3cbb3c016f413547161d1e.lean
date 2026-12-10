-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f413547161d1e
import LeanLawCn.Corpus.Law.D_6bae366fd9f94fbf9450c48a68bfc68a
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf8429b09bf

namespace LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f413547161d1e

/-! # 中华人民共和国环境保护税法实施条例：引用的法律后来修订过，对照当时的版本

本文件 2017-12-25 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国环境保护税法》10 处。本文件公布时施行的是2016-12-25 公布、2018-01-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf8429b09bf`）。 -/
def then_D_6bae366fd9f94fbf9450c48a68bfc68a : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第六条第二款", target := .para 6 2 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第五条第一款", target := .para 5 1 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 3, text := "第十二条第一款第三项", target := .item 12 1 3 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第十条第二项", target := .itemOfArticle 10 2 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 3, text := "第十条第二项", target := .itemOfArticle 10 2 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第十三条", target := .article 13 },
   { fromArticle := 10, fromPara := 2, fromItem := 0, piece := 1, text := "第十三条", target := .article 13 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第十三条", target := .article 13 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第十七条", target := .article 17 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第二十条第二款", target := .para 20 2 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_6bae366fd9f94fbf9450c48a68bfc68a_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf8429b09bf.skeleton then_D_6bae366fd9f94fbf9450c48a68bfc68a = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_6bae366fd9f94fbf9450c48a68bfc68a_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f413547161d1e.articles then_D_6bae366fd9f94fbf9450c48a68bfc68a = true := by decide +kernel

/-- 第6条：当时的版本和现行版本全文一字不差。 -/
theorem D_6bae366fd9f94fbf9450c48a68bfc68a_a6_same : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf8429b09bf.articles LeanLawCn.Corpus.Law.D_6bae366fd9f94fbf9450c48a68bfc68a.articles 6 6 = true := by decide +kernel

/-- 第5条：当时的版本和现行版本全文一字不差。 -/
theorem D_6bae366fd9f94fbf9450c48a68bfc68a_a5_same : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf8429b09bf.articles LeanLawCn.Corpus.Law.D_6bae366fd9f94fbf9450c48a68bfc68a.articles 5 5 = true := by decide +kernel

/-- 第12条：当时的版本和现行版本全文一字不差。 -/
theorem D_6bae366fd9f94fbf9450c48a68bfc68a_a12_same : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf8429b09bf.articles LeanLawCn.Corpus.Law.D_6bae366fd9f94fbf9450c48a68bfc68a.articles 12 12 = true := by decide +kernel

/-- 第10条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_6bae366fd9f94fbf9450c48a68bfc68a_a10_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf8429b09bf.articles LeanLawCn.Corpus.Law.D_6bae366fd9f94fbf9450c48a68bfc68a.articles 10 = true := by decide +kernel

/-- 第13条：当时的版本和现行版本全文一字不差。 -/
theorem D_6bae366fd9f94fbf9450c48a68bfc68a_a13_same : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf8429b09bf.articles LeanLawCn.Corpus.Law.D_6bae366fd9f94fbf9450c48a68bfc68a.articles 13 13 = true := by decide +kernel

/-- 第17条：当时的版本和现行版本全文一字不差。 -/
theorem D_6bae366fd9f94fbf9450c48a68bfc68a_a17_same : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf8429b09bf.articles LeanLawCn.Corpus.Law.D_6bae366fd9f94fbf9450c48a68bfc68a.articles 17 17 = true := by decide +kernel

/-- 第20条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_6bae366fd9f94fbf9450c48a68bfc68a_a20_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf8429b09bf.articles LeanLawCn.Corpus.Law.D_6bae366fd9f94fbf9450c48a68bfc68a.articles 20 = true := by decide +kernel

end LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f413547161d1e
