-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819150415e01916e74b4e654ed
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf8af050b81
import LeanLawCn.Corpus.Law.D_ff8081818234ccb501829f46c6ac2a5a
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081819150415e01916e74b4e654ed

/-! # 最高人民法院关于审理垄断民事纠纷案件适用法律若干问题的解释：引用其他法律

按目标计一共 60 处。60 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）1 处，都找得到。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第二百七十六条", target := .article 276 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819150415e01916e74b4e654ed.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 引用《中华人民共和国反垄断法》（`LeanLawCn.Corpus.Law.D_ff8081818234ccb501829f46c6ac2a5a`，2022-08-01 施行的现行文本）52 处，都找得到。 -/
def to_D_ff8081818234ccb501829f46c6ac2a5a : List Ref :=
  [{ fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第十五条第二款", target := .para 15 2 },
   { fromArticle := 14, fromPara := 4, fromItem := 0, piece := 1, text := "第十七条第一项至第五项", target := .itemOfArticle 17 1 },
   { fromArticle := 14, fromPara := 4, fromItem := 0, piece := 1, text := "第十七条第一项至第五项", target := .itemOfArticle 17 2 },
   { fromArticle := 14, fromPara := 4, fromItem := 0, piece := 1, text := "第十七条第一项至第五项", target := .itemOfArticle 17 3 },
   { fromArticle := 14, fromPara := 4, fromItem := 0, piece := 1, text := "第十七条第一项至第五项", target := .itemOfArticle 17 4 },
   { fromArticle := 14, fromPara := 4, fromItem := 0, piece := 1, text := "第十七条第一项至第五项", target := .itemOfArticle 17 5 },
   { fromArticle := 14, fromPara := 4, fromItem := 0, piece := 3, text := "第十八条第一款第一项、第二项", target := .item 18 1 1 },
   { fromArticle := 14, fromPara := 4, fromItem := 0, piece := 3, text := "第十八条第一款第一项、第二项", target := .item 18 1 2 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "第十六条", target := .article 16 },
   { fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "第十七条", target := .article 17 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "第十七条", target := .article 17 },
   { fromArticle := 20, fromPara := 2, fromItem := 0, piece := 3, text := "第二十条", target := .article 20 },
   { fromArticle := 20, fromPara := 2, fromItem := 0, piece := 5, text := "第十七条", target := .article 17 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "第十八条第一款第一项、第二项", target := .item 18 1 1 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "第十八条第一款第一项、第二项", target := .item 18 1 2 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第十八条第一款", target := .para 18 1 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 3, text := "第二款", target := .para 18 2 },
   { fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "第十八条第一款", target := .para 18 1 },
   { fromArticle := 24, fromPara := 1, fromItem := 0, piece := 1, text := "第十七条", target := .article 17 },
   { fromArticle := 24, fromPara := 2, fromItem := 0, piece := 1, text := "第十八条", target := .article 18 },
   { fromArticle := 25, fromPara := 1, fromItem := 1, piece := 1, text := "第十七条", target := .article 17 },
   { fromArticle := 25, fromPara := 1, fromItem := 2, piece := 1, text := "第十八条", target := .article 18 },
   { fromArticle := 25, fromPara := 1, fromItem := 2, piece := 3, text := "第十九条", target := .article 19 },
   { fromArticle := 25, fromPara := 1, fromItem := 3, piece := 1, text := "第二十二条", target := .article 22 },
   { fromArticle := 27, fromPara := 1, fromItem := 0, piece := 1, text := "第二十条第一款第一项至第五项", target := .item 20 1 1 },
   { fromArticle := 27, fromPara := 1, fromItem := 0, piece := 1, text := "第二十条第一款第一项至第五项", target := .item 20 1 2 },
   { fromArticle := 27, fromPara := 1, fromItem := 0, piece := 1, text := "第二十条第一款第一项至第五项", target := .item 20 1 3 },
   { fromArticle := 27, fromPara := 1, fromItem := 0, piece := 1, text := "第二十条第一款第一项至第五项", target := .item 20 1 4 },
   { fromArticle := 27, fromPara := 1, fromItem := 0, piece := 1, text := "第二十条第一款第一项至第五项", target := .item 20 1 5 },
   { fromArticle := 28, fromPara := 1, fromItem := 0, piece := 1, text := "第二十二条第一款", target := .para 22 1 },
   { fromArticle := 30, fromPara := 1, fromItem := 0, piece := 1, text := "第二十三条", target := .article 23 },
   { fromArticle := 30, fromPara := 1, fromItem := 0, piece := 3, text := "第二十四条", target := .article 24 },
   { fromArticle := 32, fromPara := 1, fromItem := 0, piece := 1, text := "第二十三条", target := .article 23 },
   { fromArticle := 33, fromPara := 1, fromItem := 0, piece := 1, text := "第二十三条", target := .article 23 },
   { fromArticle := 34, fromPara := 1, fromItem := 0, piece := 1, text := "第二十四条第一款第二项、第三项", target := .item 24 1 2 },
   { fromArticle := 34, fromPara := 1, fromItem := 0, piece := 1, text := "第二十四条第一款第二项、第三项", target := .item 24 1 3 },
   { fromArticle := 35, fromPara := 1, fromItem := 0, piece := 1, text := "第二十二条", target := .article 22 },
   { fromArticle := 36, fromPara := 1, fromItem := 0, piece := 1, text := "第二十二条第一款第一项", target := .item 22 1 1 },
   { fromArticle := 37, fromPara := 1, fromItem := 0, piece := 1, text := "第二十二条第一款第二项", target := .item 22 1 2 },
   { fromArticle := 37, fromPara := 3, fromItem := 0, piece := 1, text := "第二十二条第一款第二项", target := .item 22 1 2 },
   { fromArticle := 38, fromPara := 1, fromItem := 0, piece := 1, text := "第二十二条第一款第三项", target := .item 22 1 3 },
   { fromArticle := 38, fromPara := 2, fromItem := 0, piece := 1, text := "第二十二条第一款第三项", target := .item 22 1 3 },
   { fromArticle := 38, fromPara := 3, fromItem := 0, piece := 1, text := "第二十二条第一款第三项", target := .item 22 1 3 },
   { fromArticle := 39, fromPara := 1, fromItem := 0, piece := 1, text := "第二十二条第一款第四项", target := .item 22 1 4 },
   { fromArticle := 39, fromPara := 3, fromItem := 0, piece := 1, text := "第二十二条第一款第四项", target := .item 22 1 4 },
   { fromArticle := 40, fromPara := 1, fromItem := 0, piece := 1, text := "第二十二条第一款第五项", target := .item 22 1 5 },
   { fromArticle := 40, fromPara := 2, fromItem := 0, piece := 1, text := "第二十二条第一款第五项", target := .item 22 1 5 },
   { fromArticle := 40, fromPara := 3, fromItem := 0, piece := 1, text := "第二十二条第一款第五项", target := .item 22 1 5 },
   { fromArticle := 41, fromPara := 1, fromItem := 0, piece := 1, text := "第二十二条第一款第六项", target := .item 22 1 6 },
   { fromArticle := 41, fromPara := 4, fromItem := 0, piece := 1, text := "第二十二条第一款第六项", target := .item 22 1 6 },
   { fromArticle := 42, fromPara := 1, fromItem := 1, piece := 1, text := "第二十二条", target := .article 22 },
   { fromArticle := 47, fromPara := 1, fromItem := 0, piece := 1, text := "第六十条", target := .article 60 }]

/-- 《中华人民共和国反垄断法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818234ccb501829f46c6ac2a5a_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818234ccb501829f46c6ac2a5a.skeleton to_D_ff8081818234ccb501829f46c6ac2a5a = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818234ccb501829f46c6ac2a5a_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819150415e01916e74b4e654ed.articles to_D_ff8081818234ccb501829f46c6ac2a5a = true := by decide +kernel

/-- 引用《中华人民共和国电子商务法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf8af050b81`，2019-01-01 施行的现行文本）4 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf8af050b81 : List Ref :=
  [{ fromArticle := 25, fromPara := 1, fromItem := 3, piece := 3, text := "第二十二条", target := .article 22 },
   { fromArticle := 25, fromPara := 1, fromItem := 4, piece := 1, text := "第三十五条", target := .article 35 },
   { fromArticle := 42, fromPara := 1, fromItem := 1, piece := 3, text := "第二十二条", target := .article 22 },
   { fromArticle := 42, fromPara := 1, fromItem := 2, piece := 1, text := "第三十五条", target := .article 35 }]

/-- 《中华人民共和国电子商务法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf8af050b81_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf8af050b81.skeleton to_D_2c909fdd678bf17901678bf8af050b81 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf8af050b81_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819150415e01916e74b4e654ed.articles to_D_2c909fdd678bf17901678bf8af050b81 = true := by decide +kernel

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）3 处，都找得到。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 26, fromPara := 1, fromItem := 0, piece := 1, text := "第一千一百六十八条", target := .article 1168 },
   { fromArticle := 26, fromPara := 2, fromItem := 0, piece := 1, text := "第一千一百六十九条第一款", target := .para 1169 1 },
   { fromArticle := 48, fromPara := 1, fromItem := 0, piece := 1, text := "第一百五十三条", target := .article 153 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819150415e01916e74b4e654ed.articles to_CivilCode = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081819150415e01916e74b4e654ed
