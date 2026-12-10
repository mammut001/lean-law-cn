-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40e87aa90a70
import LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf70bc70587

namespace LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f40e87aa90a70

/-! # 广播电台电视台播放录音制品支付报酬暂行办法：引用的法律后来修订过，对照当时的版本

本文件 2011-01-08 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国著作权法》2 处。本文件公布时施行的是2010-02-26 公布、2010-04-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf70bc70587`）。 -/
def then_D_ff808081752b7d430175e4766bab1557 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国著作权法》(以下称著作权法)第四十四条", target := .article 44 },
   { fromArticle := 2, fromPara := 3, fromItem := 0, piece := 1, text := "第四十四条", target := .article 44 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808081752b7d430175e4766bab1557_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf70bc70587.skeleton then_D_ff808081752b7d430175e4766bab1557 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808081752b7d430175e4766bab1557_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40e87aa90a70.articles then_D_ff808081752b7d430175e4766bab1557 = true := by decide +kernel

/-- 第44条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808081752b7d430175e4766bab1557_a44_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf70bc70587.articles LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557.articles 44 = true := by decide +kernel

end LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f40e87aa90a70
