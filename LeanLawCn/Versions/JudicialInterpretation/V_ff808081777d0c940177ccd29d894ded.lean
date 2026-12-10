-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177ccd29d894ded
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357
import LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05

namespace LeanLawCn.Versions.JudicialInterpretation.V_ff808081777d0c940177ccd29d894ded

/-! # 最高人民法院关于民事诉讼证据的若干规定：引用的法律后来修订过，对照当时的版本

本文件 2019-12-25 公布。它引用的法律，现行版本是在这之后才施行的；这里拿本文件公布时施行的版本（数据库里标为“已修改”的旧版本）对照：引用的目标当时在不在，被引的那一条旧版本和现行版本全文是否相同，原文现在在哪一条。 -/

/-- 引用《最高人民法院关于适用《中华人民共和国民事诉讼法》的解释》8 处。本文件公布时施行的是2015-01-30 公布、2015-02-04 施行的版本（`LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357`）。 -/
def then_D_ff80818181cdceb30181d801c31c4070 : List Ref :=
  [{ fromArticle := 8, fromPara := 1, fromItem := 0, piece := 0, text := "《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》第九十六条第一款", target := .para 96 1 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》第九十六条第一款", target := .para 96 1 },
   { fromArticle := 30, fromPara := 2, fromItem := 0, piece := 1, text := "《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》第九十六条第一款", target := .para 96 1 },
   { fromArticle := 45, fromPara := 1, fromItem := 0, piece := 1, text := "《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》第一百一十二条", target := .article 112 },
   { fromArticle := 48, fromPara := 2, fromItem := 0, piece := 1, text := "《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》第一百一十三条", target := .article 113 },
   { fromArticle := 69, fromPara := 3, fromItem := 0, piece := 1, text := "《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》第九十六条第一款", target := .para 96 1 },
   { fromArticle := 83, fromPara := 1, fromItem := 0, piece := 3, text := "《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》第一百二十二条", target := .article 122 },
   { fromArticle := 89, fromPara := 2, fromItem := 0, piece := 1, text := "《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》第二百二十九条", target := .article 229 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff80818181cdceb30181d801c31c4070_found : unresolved LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357.skeleton then_D_ff80818181cdceb30181d801c31c4070 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff80818181cdceb30181d801c31c4070_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177ccd29d894ded.articles then_D_ff80818181cdceb30181d801c31c4070 = true := by decide +kernel

/-- 第96条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff80818181cdceb30181d801c31c4070_a96_changed : changedText LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357.articles LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070.articles 96 = true := by decide +kernel

/-- 第112条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff80818181cdceb30181d801c31c4070_a112_same : sameText LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357.articles LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070.articles 112 112 = true := by decide +kernel

/-- 第113条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff80818181cdceb30181d801c31c4070_a113_changed : changedText LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357.articles LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070.articles 113 = true := by decide +kernel

/-- 第122条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff80818181cdceb30181d801c31c4070_a122_changed : changedText LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357.articles LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070.articles 122 = true := by decide +kernel

/-- 第229条：当时的版本和现行版本全文一字不差。 -/
theorem D_ff80818181cdceb30181d801c31c4070_a229_same : sameText LeanLawCn.History.JudicialInterpretation.H_402881e45ffb0c10015ffb57d5ba0357.articles LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070.articles 229 229 = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》17 处。本文件公布时施行的是2017-06-27 公布、2017-07-01 施行的版本（`LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05`）。 -/
def then_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 25, fromPara := 1, fromItem := 0, piece := 1, text := "第八十一条", target := .article 81 },
   { fromArticle := 25, fromPara := 2, fromItem := 0, piece := 1, text := "第八十一条第一款", target := .para 81 1 },
   { fromArticle := 33, fromPara := 2, fromItem := 0, piece := 1, text := "第一百一十一条", target := .article 111 },
   { fromArticle := 42, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十一条", target := .article 111 },
   { fromArticle := 52, fromPara := 1, fromItem := 0, piece := 1, text := "第六十五条第二款", target := .para 65 2 },
   { fromArticle := 55, fromPara := 1, fromItem := 1, piece := 1, text := "第一百二十七条", target := .article 127 },
   { fromArticle := 56, fromPara := 1, fromItem := 0, piece := 1, text := "第一百三十三条第四项", target := .itemOfArticle 133 4 },
   { fromArticle := 63, fromPara := 3, fromItem := 0, piece := 1, text := "第一百一十一条", target := .article 111 },
   { fromArticle := 73, fromPara := 2, fromItem := 0, piece := 1, text := "第一百一十条", target := .article 110 },
   { fromArticle := 76, fromPara := 2, fromItem := 0, piece := 1, text := "第七十三条", target := .article 73 },
   { fromArticle := 78, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十条", target := .article 110 },
   { fromArticle := 78, fromPara := 1, fromItem := 0, piece := 3, text := "第一百一十一条", target := .article 111 },
   { fromArticle := 78, fromPara := 2, fromItem := 0, piece := 1, text := "第一百一十一条", target := .article 111 },
   { fromArticle := 79, fromPara := 1, fromItem := 0, piece := 1, text := "第七十八条", target := .article 78 },
   { fromArticle := 83, fromPara := 1, fromItem := 0, piece := 1, text := "第七十九条", target := .article 79 },
   { fromArticle := 98, fromPara := 2, fromItem := 0, piece := 1, text := "第一百一十条", target := .article 110 },
   { fromArticle := 98, fromPara := 2, fromItem := 0, piece := 3, text := "第一百一十一条", target := .article 111 }]

/-- 在当时的版本里，这些目标都找得到。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.skeleton then_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem then_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177ccd29d894ded.articles then_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 第81条：当时的全文，一字不差就是现行版本的第84条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a81_moved_a84 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 81 84 = true := by decide +kernel

/-- 第81条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a81_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 81 = true := by decide +kernel

/-- 第111条：当时的全文，一字不差就是现行版本的第114条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a111_moved_a114 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 111 114 = true := by decide +kernel

/-- 第111条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a111_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 111 = true := by decide +kernel

/-- 第65条：当时的全文，一字不差就是现行版本的第68条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a65_moved_a68 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 65 68 = true := by decide +kernel

/-- 第65条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a65_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 65 = true := by decide +kernel

/-- 第127条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a127_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 127 = true := by decide +kernel

/-- 第133条：当时的全文，一字不差就是现行版本的第136条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a133_moved_a136 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 133 136 = true := by decide +kernel

/-- 第133条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a133_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 133 = true := by decide +kernel

/-- 第110条：当时的全文，一字不差就是现行版本的第113条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a110_moved_a113 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 110 113 = true := by decide +kernel

/-- 第110条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a110_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 110 = true := by decide +kernel

/-- 第73条：当时的全文，一字不差就是现行版本的第76条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a73_moved_a76 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 73 76 = true := by decide +kernel

/-- 第73条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a73_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 73 = true := by decide +kernel

/-- 第78条：当时的全文，一字不差就是现行版本的第81条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a78_moved_a81 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 78 81 = true := by decide +kernel

/-- 第78条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a78_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 78 = true := by decide +kernel

/-- 第79条：当时的全文，一字不差就是现行版本的第82条。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a79_moved_a82 : sameText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 79 82 = true := by decide +kernel

/-- 第79条：当时的版本和现行版本都有这一条，全文不同。 -/
theorem D_ff8081818a21dc13018b425303b7086d_a79_changed : changedText LeanLawCn.History.Law.H_2c909fdd678bf17901678bf856910a05.articles LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.articles 79 = true := by decide +kernel

end LeanLawCn.Versions.JudicialInterpretation.V_ff808081777d0c940177ccd29d894ded
