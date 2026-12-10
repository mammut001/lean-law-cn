-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96971c017b9bbbb82913ea
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7670606ef
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081817b96971c017b9bbbb82913ea

/-! # 最高人民法院关于审理使用人脸识别技术处理个人信息相关民事案件适用法律若干问题的规定：引用其他法律

按目标计一共 19 处。19 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）14 处，都找得到。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 1, fromPara := 3, fromItem := 0, piece := 1, text := "第一千零三十四条", target := .article 1034 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第九百九十八条", target := .article 998 },
   { fromArticle := 6, fromPara := 2, fromItem := 0, piece := 1, text := "第一千零三十五条第一款", target := .para 1035 1 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百六十八条", target := .article 1168 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 3, text := "第一千一百六十九条第一款", target := .para 1169 1 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 5, text := "第一千一百七十条", target := .article 1170 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 7, text := "第一千一百七十一条", target := .article 1171 },
   { fromArticle := 7, fromPara := 2, fromItem := 0, piece := 1, text := "第一千一百九十五条", target := .article 1195 },
   { fromArticle := 7, fromPara := 2, fromItem := 0, piece := 3, text := "第一千一百九十六条", target := .article 1196 },
   { fromArticle := 7, fromPara := 2, fromItem := 0, piece := 5, text := "第一千一百九十七条", target := .article 1197 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百八十二条", target := .article 1182 },
   { fromArticle := 8, fromPara := 2, fromItem := 0, piece := 1, text := "第一千一百八十二条", target := .article 1182 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第四百九十七条", target := .article 497 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "第九百九十四条", target := .article 994 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96971c017b9bbbb82913ea.articles to_CivilCode = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）2 处，都找得到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第六十四条", target := .article 64 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第五十五条", target := .article 55 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96971c017b9bbbb82913ea.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 引用《最高人民法院关于适用《中华人民共和国民事诉讼法》的解释》（`LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070`，2022-04-10 施行的现行文本）2 处，都找得到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff80818181cdceb30181d801c31c4070 : List Ref :=
  [{ fromArticle := 6, fromPara := 1, fromItem := 0, piece := 3, text := "《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》第九十条", target := .article 90 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 5, text := "第九十一条", target := .article 91 }]

/-- 《最高人民法院关于适用《中华人民共和国民事诉讼法》的解释》现行文本里，这些目标都找得到。 -/
theorem to_D_ff80818181cdceb30181d801c31c4070_found : unresolved LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d801c31c4070.skeleton to_D_ff80818181cdceb30181d801c31c4070 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff80818181cdceb30181d801c31c4070_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96971c017b9bbbb82913ea.articles to_D_ff80818181cdceb30181d801c31c4070 = true := by decide +kernel

/-- 引用《中华人民共和国消费者权益保护法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7670606ef`，2014-03-15 施行的现行文本）1 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf7670606ef : List Ref :=
  [{ fromArticle := 14, fromPara := 1, fromItem := 0, piece := 3, text := "第四十七条", target := .article 47 }]

/-- 《中华人民共和国消费者权益保护法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf7670606ef_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7670606ef.skeleton to_D_2c909fdd678bf17901678bf7670606ef = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf7670606ef_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96971c017b9bbbb82913ea.articles to_D_2c909fdd678bf17901678bf7670606ef = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081817b96971c017b9bbbb82913ea
