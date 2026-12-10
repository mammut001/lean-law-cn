-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40f952c30f20
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f
import LeanLawCn.History.Law.H_npc_gjpc2010

namespace LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f40f952c30f20

/-! # 国家赔偿费用管理条例：引用的法律后来修订过，对照当时的版本

本文件 2011-01-17 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国国家赔偿法》2 处。本文件公布时施行的是2010-04-29 公布、2010-12-01 施行的版本（`LeanLawCn.History.Law.H_npc_gjpc2010`）。 -/
def then_D_2c909fdd678bf17901678bf74c26069f : List Ref :=
  [{ fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第十六条", target := .article 16 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 3, text := "第三十一条", target := .article 31 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_2c909fdd678bf17901678bf74c26069f_found : unresolved LeanLawCn.History.Law.H_npc_gjpc2010.skeleton then_D_2c909fdd678bf17901678bf74c26069f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_2c909fdd678bf17901678bf74c26069f_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40f952c30f20.articles then_D_2c909fdd678bf17901678bf74c26069f = true := by decide +kernel

/-- 第16条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_2c909fdd678bf17901678bf74c26069f_a16_changed : changedText LeanLawCn.History.Law.H_npc_gjpc2010.articles LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f.articles 16 = true := by decide +kernel

/-- 第31条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_2c909fdd678bf17901678bf74c26069f_a31_changed : changedText LeanLawCn.History.Law.H_npc_gjpc2010.articles LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f.articles 31 = true := by decide +kernel

end LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f40f952c30f20
