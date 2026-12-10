-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.Law.D_ff80808172b5f24f0172e4dc755418c0
import LeanLawCn.Corpus.Law.D_ff808181944069720194960dcea345a2
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf896c80b45

namespace LeanLawCn.Versions.Law.V_ff80808172b5f24f0172e4dc755418c0

/-! # 中华人民共和国公职人员政务处分法：引用的法律后来修订过，对照当时的版本

本文件 2020-06-20 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国监察法》3 处。本文件公布时施行的是2018-03-20 公布、2018-03-20 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf896c80b45`）。 -/
def then_D_ff808181944069720194960dcea345a2 : List Ref :=
  [{ fromArticle := 2, fromPara := 3, fromItem := 0, piece := 1, text := "《中华人民共和国监察法》第十五条", target := .article 15 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 0, text := "《中华人民共和国监察法》第十五条第六项", target := .itemOfArticle 15 6 },
   { fromArticle := 23, fromPara := 2, fromItem := 0, piece := 0, text := "《中华人民共和国监察法》第十五条第二项", target := .itemOfArticle 15 2 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181944069720194960dcea345a2_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf896c80b45.skeleton then_D_ff808181944069720194960dcea345a2 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181944069720194960dcea345a2_quoted : allQuoted LeanLawCn.Corpus.Law.D_ff80808172b5f24f0172e4dc755418c0.articles then_D_ff808181944069720194960dcea345a2 = true := by decide +kernel

/-- 第15条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181944069720194960dcea345a2_a15_same : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf896c80b45.articles LeanLawCn.Corpus.Law.D_ff808181944069720194960dcea345a2.articles 15 15 = true := by decide +kernel

end LeanLawCn.Versions.Law.V_ff80808172b5f24f0172e4dc755418c0
