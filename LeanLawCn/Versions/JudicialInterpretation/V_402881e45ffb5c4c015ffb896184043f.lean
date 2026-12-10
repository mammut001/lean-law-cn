-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb5c4c015ffb896184043f
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.History.Law.H_xingfa20021228

namespace LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffb5c4c015ffb896184043f

/-! # 最高人民法院、最高人民检察院关于办理利用互联网、移动通讯终端、声讯台制作、复制、出版、贩卖、传播淫秽电子信息刑事案件具体应用法律若干问题的解释：引用的法律后来修订过，对照当时的版本

本文件 2004-09-03 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国刑法》10 处。本文件公布时施行的是2002-12-28 公布、2002-12-28 施行的版本（`LeanLawCn.History.Law.H_xingfa20021228`）。 -/
def then_D_ff808181796a636a0179822a19640c92 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第三百六十三条第一款", target := .para 363 1 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 3, text := "第三百六十三条第一款", target := .para 363 1 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 5, text := "第三百六十三条第一款", target := .para 363 1 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第三百六十四条第一款", target := .para 364 1 },
   { fromArticle := 3, fromPara := 2, fromItem := 0, piece := 3, text := "第三百六十四条第一款", target := .para 364 1 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第三百六十三条第一款", target := .para 363 1 },
   { fromArticle := 5, fromPara := 2, fromItem := 0, piece := 5, text := "第三百六十三条第一款", target := .para 363 1 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第三百六十三条第一款", target := .para 363 1 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 3, text := "第三百六十四条第一款", target := .para 364 1 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第三百六十七条第一款", target := .para 367 1 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181796a636a0179822a19640c92_found : unresolved LeanLawCn.History.Law.H_xingfa20021228.skeleton then_D_ff808181796a636a0179822a19640c92 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181796a636a0179822a19640c92_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb5c4c015ffb896184043f.articles then_D_ff808181796a636a0179822a19640c92 = true := by decide +kernel

/-- 第363条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a363_same : sameText LeanLawCn.History.Law.H_xingfa20021228.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 363 363 = true := by decide +kernel

/-- 第364条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a364_same : sameText LeanLawCn.History.Law.H_xingfa20021228.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 364 364 = true := by decide +kernel

/-- 第367条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff808181796a636a0179822a19640c92_a367_same : sameText LeanLawCn.History.Law.H_xingfa20021228.articles LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.articles 367 367 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_402881e45ffb5c4c015ffb896184043f
