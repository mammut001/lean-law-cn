-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177ccf1bb924e92
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05
import LeanLawCn.History.Law.H_ff8080816f135f46016f2169de9b1ace

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff808081777d0c940177ccf1bb924e92

/-! # 最高人民法院关于审理侵犯商业秘密民事案件适用法律若干问题的规定：引用的法律后来修订过，对照当时的版本

本文件 2020-09-10 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国反不正当竞争法》13 处。本文件公布时施行的是2019-04-23 公布、2019-04-23 施行的版本（`LeanLawCn.History.Law.H_ff8080816f135f46016f2169de9b1ace`）。 -/
def then_D_ff808181971552b40197b1016efc5437 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第九条第四款", target := .para 9 4 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 1, text := "第九条第四款", target := .para 9 4 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第九条第四款", target := .para 9 4 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第九条第四款", target := .para 9 4 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第九条第四款", target := .para 9 4 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第九条第一款", target := .para 9 1 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第九条", target := .article 9 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第九条第一款", target := .para 9 1 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第九条第三款", target := .para 9 3 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第三十二条第二款", target := .para 32 2 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第九条", target := .article 9 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第十七条", target := .article 17 },
   { fromArticle := 20, fromPara := 2, fromItem := 0, piece := 1, text := "第十七条第四款", target := .para 17 4 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff808181971552b40197b1016efc5437_found : unresolved LeanLawCn.History.Law.H_ff8080816f135f46016f2169de9b1ace.skeleton then_D_ff808181971552b40197b1016efc5437 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff808181971552b40197b1016efc5437_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177ccf1bb924e92.articles then_D_ff808181971552b40197b1016efc5437 = true := by decide +kernel

/-- 第9条：当时的全文，一字不差就是现行版本的第10条。 -/
theorem D_ff808181971552b40197b1016efc5437_a9_moved_a10 : sameText LeanLawCn.History.Law.H_ff8080816f135f46016f2169de9b1ace.articles LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437.articles 9 10 = true := by decide +kernel

/-- 第9条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181971552b40197b1016efc5437_a9_changed : changedText LeanLawCn.History.Law.H_ff8080816f135f46016f2169de9b1ace.articles LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437.articles 9 = true := by decide +kernel

/-- 第32条：当时的全文，一字不差就是现行版本的第39条。 -/
theorem D_ff808181971552b40197b1016efc5437_a32_moved_a39 : sameText LeanLawCn.History.Law.H_ff8080816f135f46016f2169de9b1ace.articles LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437.articles 32 39 = true := by decide +kernel

/-- 第32条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181971552b40197b1016efc5437_a32_changed : changedText LeanLawCn.History.Law.H_ff8080816f135f46016f2169de9b1ace.articles LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437.articles 32 = true := by decide +kernel

/-- 第17条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff808181971552b40197b1016efc5437_a17_changed : changedText LeanLawCn.History.Law.H_ff8080816f135f46016f2169de9b1ace.articles LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437.articles 17 = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》3 处。本文件公布时施行的是2017-06-27 公布、2017-07-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05`）。 -/
def then_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 15, fromPara := 2, fromItem := 0, piece := 2, text := "第一百条", target := .article 100 },
   { fromArticle := 15, fromPara := 2, fromItem := 0, piece := 4, text := "第一百零一条", target := .article 101 },
   { fromArticle := 21, fromPara := 2, fromItem := 0, piece := 3, text := "第一百一十一条", target := .article 111 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.skeleton then_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177ccf1bb924e92.articles then_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 第100条：当时的全文，一字不差就是现行版本的第103条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a100_moved_a103 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 100 103 = true := by decide +kernel

/-- 第100条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a100_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 100 = true := by decide +kernel

/-- 第101条：当时的全文，一字不差就是现行版本的第104条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a101_moved_a104 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 101 104 = true := by decide +kernel

/-- 第101条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a101_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 101 = true := by decide +kernel

/-- 第111条：当时的全文，一字不差就是现行版本的第114条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a111_moved_a114 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 111 114 = true := by decide +kernel

/-- 第111条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a111_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 111 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff808081777d0c940177ccf1bb924e92
