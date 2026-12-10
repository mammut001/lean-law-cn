-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.Decision.D_ff808081774c72b30177709e8cd51b89
import LeanLawCn.Corpus.Law.D_ff80808175265dd40175e47c7c140ecb
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7ea380857

namespace LeanLawCn.Versions.Decision.V_ff808081774c72b30177709e8cd51b89

/-! # 中华人民共和国澳门特别行政区选举第十三届全国人民代表大会代表的办法：引用的法律后来修订过，对照当时的版本

本文件 2017-03-15 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》1 处。本文件公布时施行的是2015-08-29 公布、2015-08-29 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7ea380857`）。 -/
def then_D_ff80808175265dd40175e47c7c140ecb : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》第十五条第三款", target := .para 15 3 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff80808175265dd40175e47c7c140ecb_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7ea380857.skeleton then_D_ff80808175265dd40175e47c7c140ecb = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff80808175265dd40175e47c7c140ecb_quoted : allQuoted LeanLawCn.Corpus.Decision.D_ff808081774c72b30177709e8cd51b89.articles then_D_ff80808175265dd40175e47c7c140ecb = true := by decide +kernel

/-- 第15条：当时的全文，一字不差就是现行版本的第16条。 -/
theorem D_ff80808175265dd40175e47c7c140ecb_a15_moved_a16 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7ea380857.articles LeanLawCn.Corpus.Law.D_ff80808175265dd40175e47c7c140ecb.articles 15 16 = true := by decide +kernel

/-- 第15条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff80808175265dd40175e47c7c140ecb_a15_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf7ea380857.articles LeanLawCn.Corpus.Law.D_ff80808175265dd40175e47c7c140ecb.articles 15 = true := by decide +kernel

end LeanLawCn.Versions.Decision.V_ff808081774c72b30177709e8cd51b89
