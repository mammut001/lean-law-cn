-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817a9a35ae017abcb567301afa
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff8081817a9a35ae017abcb567301afa

/-! # 人民检察院民事诉讼监督规则：引用的法律后来修订过，对照当时的版本

本文件 2021-06-26 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《中华人民共和国民事诉讼法》17 处。本文件公布时施行的是2017-06-27 公布、2017-07-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05`）。 -/
def then_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国民事诉讼法》第四十四条", target := .article 44 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国民事诉讼法》第四十四条第二款", target := .para 44 2 },
   { fromArticle := 19, fromPara := 1, fromItem := 1, piece := 1, text := "《中华人民共和国民事诉讼法》第二百零九条第一款", target := .para 209 1 },
   { fromArticle := 27, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国民事诉讼法》第二百零九条第一款", target := .para 209 1 },
   { fromArticle := 29, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国民事诉讼法》第二百零九条第一款", target := .para 209 1 },
   { fromArticle := 64, fromPara := 1, fromItem := 3, piece := 1, text := "《中华人民共和国民事诉讼法》第五十五条", target := .article 55 },
   { fromArticle := 74, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国民事诉讼法》第二百条", target := .article 200 },
   { fromArticle := 76, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国民事诉讼法》第二百条第一项", target := .itemOfArticle 200 1 },
   { fromArticle := 76, fromPara := 2, fromItem := 0, piece := 5, text := "《中华人民共和国民事诉讼法》第二百条第一项", target := .itemOfArticle 200 1 },
   { fromArticle := 77, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国民事诉讼法》第二百条第二项", target := .itemOfArticle 200 2 },
   { fromArticle := 78, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国民事诉讼法》第二百条第六项", target := .itemOfArticle 200 6 },
   { fromArticle := 79, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国民事诉讼法》第二百条第七项", target := .itemOfArticle 200 7 },
   { fromArticle := 80, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国民事诉讼法》第二百条第九项", target := .itemOfArticle 200 9 },
   { fromArticle := 90, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国民事诉讼法》第二百条", target := .article 200 },
   { fromArticle := 90, fromPara := 1, fromItem := 0, piece := 3, text := "第二百零八条", target := .article 208 },
   { fromArticle := 98, fromPara := 1, fromItem := 0, piece := 0, text := "《中华人民共和国民事诉讼法》第二百零八条第三款", target := .para 208 3 },
   { fromArticle := 99, fromPara := 1, fromItem := 0, piece := 0, text := "《中华人民共和国民事诉讼法》第二百零八条第三款", target := .para 208 3 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.skeleton then_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817a9a35ae017abcb567301afa.articles then_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 第44条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a44_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 44 = true := by decide +kernel

/-- 第209条：当时的全文，一字不差就是现行版本的第220条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a209_moved_a220 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 209 220 = true := by decide +kernel

/-- 第209条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a209_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 209 = true := by decide +kernel

/-- 第55条：当时的全文，一字不差就是现行版本的第58条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a55_moved_a58 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 55 58 = true := by decide +kernel

/-- 第55条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a55_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 55 = true := by decide +kernel

/-- 第200条：当时的全文，一字不差就是现行版本的第211条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a200_moved_a211 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 200 211 = true := by decide +kernel

/-- 第200条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a200_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 200 = true := by decide +kernel

/-- 第208条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a208_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 208 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff8081817a9a35ae017abcb567301afa
