-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4145fce81fa4
import LeanLawCn.Corpus.Law.D_58d7569a322b4eca9b22feaa4f5d7d4f
import LeanLawCn.History.Law.H_npc_zcf1994

namespace LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f4145fce81fa4

/-! # 仲裁委员会仲裁收费办法：引用的法律后来修订过，对照当时的版本

本文件 1995-07-28 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国仲裁法》1 处。本文件公布时施行的是1994-08-31 公布、1995-09-01 施行的版本（`LeanLawCn.History.Law.H_npc_zcf1994`）。 -/
def then_D_58d7569a322b4eca9b22feaa4f5d7d4f : List Ref :=
  [{ fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第六十一条", target := .article 61 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_58d7569a322b4eca9b22feaa4f5d7d4f_found : unresolved LeanLawCn.History.Law.H_npc_zcf1994.skeleton then_D_58d7569a322b4eca9b22feaa4f5d7d4f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_58d7569a322b4eca9b22feaa4f5d7d4f_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4145fce81fa4.articles then_D_58d7569a322b4eca9b22feaa4f5d7d4f = true := by decide +kernel

/-- 第61条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_58d7569a322b4eca9b22feaa4f5d7d4f_a61_changed : changedText LeanLawCn.History.Law.H_npc_zcf1994.articles LeanLawCn.Corpus.Law.D_58d7569a322b4eca9b22feaa4f5d7d4f.articles 61 = true := by decide +kernel

end LeanLawCn.Versions.AdministrativeRegulation.V_ff8080816f3cbb3c016f4145fce81fa4
