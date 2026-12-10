-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e46000e279016001ad832908ed
import LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf60a1b023f
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e46000e279016001ad832908ed

/-! # 最高人民法院关于适用《中华人民共和国海事诉讼特别程序法》若干问题的解释：引用其他法律

按目标计一共 55 处。55 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）5 处，都找得到。其中 5 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第二十五章", target := .chapter 4 25 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 3, text := "第二十五章", target := .chapter 4 25 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第三十二条", target := .article 32 },
   { fromArticle := 88, fromPara := 1, fromItem := 0, piece := 3, text := "第二百六十八条", target := .article 268 },
   { fromArticle := 88, fromPara := 1, fromItem := 0, piece := 5, text := "第二百六十九条", target := .article 269 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e46000e279016001ad832908ed.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 引用《中华人民共和国海事诉讼特别程序法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf60a1b023f`，2000-07-01 施行的现行文本）48 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf60a1b023f : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 5, text := "第六条第二款", target := .para 6 2 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第六条", target := .article 6 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第六条第二款", target := .para 6 2 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第六条第二款", target := .para 6 2 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第六条第二款", target := .para 6 2 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第六条第二款", target := .para 6 2 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第七条", target := .article 7 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第七条", target := .article 7 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第十一条", target := .article 11 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "第十二条", target := .article 12 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "第十三条", target := .article 13 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "第十四条", target := .article 14 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "第二十条", target := .article 20 },
   { fromArticle := 27, fromPara := 1, fromItem := 0, piece := 1, text := "第十八条第二款", target := .para 18 2 },
   { fromArticle := 27, fromPara := 1, fromItem := 0, piece := 3, text := "第七十四条", target := .article 74 },
   { fromArticle := 29, fromPara := 1, fromItem := 0, piece := 1, text := "第二十七条", target := .article 27 },
   { fromArticle := 34, fromPara := 1, fromItem := 0, piece := 1, text := "第三十三条", target := .article 33 },
   { fromArticle := 35, fromPara := 1, fromItem := 0, piece := 1, text := "第三十八条", target := .article 38 },
   { fromArticle := 38, fromPara := 1, fromItem := 0, piece := 1, text := "第五十条", target := .article 50 },
   { fromArticle := 38, fromPara := 1, fromItem := 0, piece := 3, text := "第三章第一节", target := .chapterSection 1 3 1 },
   { fromArticle := 41, fromPara := 1, fromItem := 0, piece := 1, text := "第五十三条", target := .article 53 },
   { fromArticle := 42, fromPara := 1, fromItem := 0, piece := 1, text := "第五十七条", target := .article 57 },
   { fromArticle := 46, fromPara := 1, fromItem := 0, piece := 1, text := "第六十条", target := .article 60 },
   { fromArticle := 47, fromPara := 1, fromItem := 0, piece := 1, text := "第六十四条", target := .article 64 },
   { fromArticle := 48, fromPara := 1, fromItem := 0, piece := 1, text := "第六十五条", target := .article 65 },
   { fromArticle := 51, fromPara := 1, fromItem := 0, piece := 1, text := "第七十一条", target := .article 71 },
   { fromArticle := 52, fromPara := 1, fromItem := 0, piece := 1, text := "第七十七条", target := .article 77 },
   { fromArticle := 55, fromPara := 1, fromItem := 0, piece := 1, text := "第八十条第一款", target := .para 80 1 },
   { fromArticle := 56, fromPara := 1, fromItem := 0, piece := 1, text := "第八十四条", target := .article 84 },
   { fromArticle := 56, fromPara := 1, fromItem := 0, piece := 3, text := "第八十二条", target := .article 82 },
   { fromArticle := 59, fromPara := 1, fromItem := 0, piece := 1, text := "第八十五条", target := .article 85 },
   { fromArticle := 60, fromPara := 1, fromItem := 0, piece := 1, text := "第八十六条", target := .article 86 },
   { fromArticle := 64, fromPara := 1, fromItem := 0, piece := 1, text := "第九十二条", target := .article 92 },
   { fromArticle := 65, fromPara := 1, fromItem := 0, piece := 1, text := "第九十五条", target := .article 95 },
   { fromArticle := 66, fromPara := 1, fromItem := 0, piece := 1, text := "第九十五条", target := .article 95 },
   { fromArticle := 67, fromPara := 1, fromItem := 0, piece := 1, text := "第九十五条", target := .article 95 },
   { fromArticle := 68, fromPara := 1, fromItem := 0, piece := 1, text := "第九十六条", target := .article 96 },
   { fromArticle := 70, fromPara := 1, fromItem := 0, piece := 1, text := "第一百条", target := .article 100 },
   { fromArticle := 71, fromPara := 1, fromItem := 0, piece := 1, text := "第一百条", target := .article 100 },
   { fromArticle := 79, fromPara := 1, fromItem := 0, piece := 1, text := "第一百零一条", target := .article 101 },
   { fromArticle := 80, fromPara := 1, fromItem := 0, piece := 1, text := "第一百零二条", target := .article 102 },
   { fromArticle := 83, fromPara := 1, fromItem := 0, piece := 1, text := "第一百零六条", target := .article 106 },
   { fromArticle := 85, fromPara := 1, fromItem := 0, piece := 1, text := "第一百零八条", target := .article 108 },
   { fromArticle := 87, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十一条", target := .article 111 },
   { fromArticle := 88, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十五条", target := .article 115 },
   { fromArticle := 90, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十六条", target := .article 116 },
   { fromArticle := 91, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十九条第二款", target := .para 119 2 },
   { fromArticle := 93, fromPara := 1, fromItem := 0, piece := 1, text := "第一百二十条", target := .article 120 }]

/-- 《中华人民共和国海事诉讼特别程序法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf60a1b023f_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf60a1b023f.skeleton to_D_2c909fdd678bf17901678bf60a1b023f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf60a1b023f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e46000e279016001ad832908ed.articles to_D_2c909fdd678bf17901678bf60a1b023f = true := by decide +kernel

/-- 引用《中华人民共和国海商法》（`LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c`，2026-05-01 施行的现行文本）2 处，都找得到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_1349e6aadd4947fe83ff811739825d3c : List Ref :=
  [{ fromArticle := 40, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国海商法》第八十八条", target := .article 88 },
   { fromArticle := 61, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国海商法》第一百七十条", target := .article 170 }]

/-- 《中华人民共和国海商法》现行文本里，这些目标都找得到。 -/
theorem to_D_1349e6aadd4947fe83ff811739825d3c_found : unresolved LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c.skeleton to_D_1349e6aadd4947fe83ff811739825d3c = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_1349e6aadd4947fe83ff811739825d3c_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e46000e279016001ad832908ed.articles to_D_1349e6aadd4947fe83ff811739825d3c = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e46000e279016001ad832908ed
