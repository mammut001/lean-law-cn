-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177ccd29d894ded
import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e98bd016f41e1395a015f
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808081777d0c940177ccd29d894ded

/-! # 最高人民法院关于民事诉讼证据的若干规定：引用其他法律

按目标计一共 26 处。26 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《最高人民法院关于适用《中华人民共和国民事诉讼法》的解释》（`LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070`，2022-04-10 施行的现行文本）8 处，都找得到。其中 8 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff80818181cdceb30181d801c31c4070 : List Ref :=
  [{ fromArticle := 8, fromPara := 1, fromItem := 0, piece := 0, text := "《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》第九十六条第一款", target := .para 96 1 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》第九十六条第一款", target := .para 96 1 },
   { fromArticle := 30, fromPara := 2, fromItem := 0, piece := 1, text := "《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》第九十六条第一款", target := .para 96 1 },
   { fromArticle := 45, fromPara := 1, fromItem := 0, piece := 1, text := "《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》第一百一十二条", target := .article 112 },
   { fromArticle := 48, fromPara := 2, fromItem := 0, piece := 1, text := "《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》第一百一十三条", target := .article 113 },
   { fromArticle := 69, fromPara := 3, fromItem := 0, piece := 1, text := "《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》第九十六条第一款", target := .para 96 1 },
   { fromArticle := 83, fromPara := 1, fromItem := 0, piece := 3, text := "《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》第一百二十二条", target := .article 122 },
   { fromArticle := 89, fromPara := 2, fromItem := 0, piece := 1, text := "《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》第二百二十九条", target := .article 229 }]

/-- 《最高人民法院关于适用《中华人民共和国民事诉讼法》的解释》现行文本里，这些目标都找得到。 -/
theorem to_D_ff80818181cdceb30181d801c31c4070_found : unresolved LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070.skeleton to_D_ff80818181cdceb30181d801c31c4070 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff80818181cdceb30181d801c31c4070_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177ccd29d894ded.articles to_D_ff80818181cdceb30181d801c31c4070 = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）15 处，都找得到。其中 15 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 25, fromPara := 1, fromItem := 0, piece := 1, text := "第八十一条", target := .article 81 },
   { fromArticle := 25, fromPara := 2, fromItem := 0, piece := 1, text := "第八十一条第一款", target := .para 81 1 },
   { fromArticle := 33, fromPara := 2, fromItem := 0, piece := 1, text := "第一百一十一条", target := .article 111 },
   { fromArticle := 42, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十一条", target := .article 111 },
   { fromArticle := 55, fromPara := 1, fromItem := 1, piece := 1, text := "第一百二十七条", target := .article 127 },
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

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177ccd29d894ded.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）2 处，都找不到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d_missing : List Ref :=
  [{ fromArticle := 52, fromPara := 1, fromItem := 0, piece := 1, text := "第六十五条第二款", target := .para 65 2 },
   { fromArticle := 56, fromPara := 1, fromItem := 0, piece := 1, text := "第一百三十三条第四项", target := .itemOfArticle 133 4 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找不到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_missing_none : noneResolve LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_missing_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177ccd29d894ded.articles to_D_ff8081818a21dc13018b425303b7086d_missing = true := by decide +kernel

/-- 引用《诉讼费用交纳办法》（`LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e98bd016f41e1395a015f`，2006-12-19 施行的现行文本）1 处，都找得到。 -/
def to_D_ff8080816f3e98bd016f41e1395a015f : List Ref :=
  [{ fromArticle := 38, fromPara := 1, fromItem := 0, piece := 1, text := "《诉讼费用交纳办法》第十一条", target := .article 11 }]

/-- 《诉讼费用交纳办法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f3e98bd016f41e1395a015f_found : unresolved LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e98bd016f41e1395a015f.skeleton to_D_ff8080816f3e98bd016f41e1395a015f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f3e98bd016f41e1395a015f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177ccd29d894ded.articles to_D_ff8080816f3e98bd016f41e1395a015f = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808081777d0c940177ccd29d894ded
