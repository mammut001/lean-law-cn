-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179abe49b221924
import LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf60a1b023f

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df6140179abe49b221924

/-! # 最高人民法院关于审理海事赔偿责任限制相关纠纷案件的若干规定：引用其他法律

按目标计一共 14 处。14 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国海事诉讼特别程序法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf60a1b023f`，2000-07-01 施行的现行文本）5 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf60a1b023f : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第一百零二条", target := .article 102 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第一百零六条第二款", target := .para 106 2 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十二条", target := .article 112 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十四条", target := .article 114 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十六条第一款", target := .para 116 1 }]

/-- 《中华人民共和国海事诉讼特别程序法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf60a1b023f_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf60a1b023f.skeleton to_D_2c909fdd678bf17901678bf60a1b023f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf60a1b023f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179abe49b221924.articles to_D_2c909fdd678bf17901678bf60a1b023f = true := by decide +kernel

/-- 引用《中华人民共和国海商法》（`LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c`，2026-05-01 施行的现行文本）9 处，都找得到。其中 9 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_1349e6aadd4947fe83ff811739825d3c : List Ref :=
  [{ fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零七条", target := .article 207 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零九条", target := .article 209 },
   { fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零四条", target := .article 204 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零七条", target := .article 207 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零七条", target := .article 207 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零七条", target := .article 207 },
   { fromArticle := 17, fromPara := 2, fromItem := 0, piece := 3, text := "第二百零七条", target := .article 207 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "第二百零九条", target := .article 209 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "第二百一十三条", target := .article 213 }]

/-- 《中华人民共和国海商法》现行文本里，这些目标都找得到。 -/
theorem to_D_1349e6aadd4947fe83ff811739825d3c_found : unresolved LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c.skeleton to_D_1349e6aadd4947fe83ff811739825d3c = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_1349e6aadd4947fe83ff811739825d3c_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179abe49b221924.articles to_D_1349e6aadd4947fe83ff811739825d3c = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df6140179abe49b221924
