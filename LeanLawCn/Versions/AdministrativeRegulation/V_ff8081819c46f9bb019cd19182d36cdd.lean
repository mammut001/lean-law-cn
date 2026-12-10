-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081819c46f9bb019cd19182d36cdd
import LeanLawCn.Corpus.Law.D_f99c412df98b4ea396d6709c78703111
import LeanLawCn.History.Law.H_ff808181865edc1401869b2623bf14a6

namespace LeanLawCn.Versions.AdministrativeRegulation.V_ff8081819c46f9bb019cd19182d36cdd

/-! # 中华人民共和国货物进出口管理条例：引用的法律后来修订过，对照当时的版本

本文件 2024-03-10 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国对外贸易法》6 处。本文件公布时施行的是2022-12-30 公布、2022-12-30 施行的版本（`LeanLawCn.History.Law.H_ff808181865edc1401869b2623bf14a6`）。 -/
def then_D_f99c412df98b4ea396d6709c78703111 : List Ref :=
  [{ fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第十六条", target := .article 16 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第十五条", target := .article 15 },
   { fromArticle := 33, fromPara := 1, fromItem := 0, piece := 1, text := "第十六条", target := .article 16 },
   { fromArticle := 35, fromPara := 1, fromItem := 0, piece := 1, text := "第十五条", target := .article 15 },
   { fromArticle := 57, fromPara := 1, fromItem := 3, piece := 1, text := "第十五条", target := .article 15 },
   { fromArticle := 57, fromPara := 1, fromItem := 3, piece := 3, text := "第十六条", target := .article 16 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_f99c412df98b4ea396d6709c78703111_found : unresolved LeanLawCn.History.Law.H_ff808181865edc1401869b2623bf14a6.skeleton then_D_f99c412df98b4ea396d6709c78703111 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_f99c412df98b4ea396d6709c78703111_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081819c46f9bb019cd19182d36cdd.articles then_D_f99c412df98b4ea396d6709c78703111 = true := by decide +kernel

/-- 第16条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_f99c412df98b4ea396d6709c78703111_a16_changed : changedText LeanLawCn.History.Law.H_ff808181865edc1401869b2623bf14a6.articles LeanLawCn.Corpus.Law.D_f99c412df98b4ea396d6709c78703111.articles 16 = true := by decide +kernel

/-- 第15条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_f99c412df98b4ea396d6709c78703111_a15_changed : changedText LeanLawCn.History.Law.H_ff808181865edc1401869b2623bf14a6.articles LeanLawCn.Corpus.Law.D_f99c412df98b4ea396d6709c78703111.articles 15 = true := by decide +kernel

end LeanLawCn.Versions.AdministrativeRegulation.V_ff8081819c46f9bb019cd19182d36cdd
