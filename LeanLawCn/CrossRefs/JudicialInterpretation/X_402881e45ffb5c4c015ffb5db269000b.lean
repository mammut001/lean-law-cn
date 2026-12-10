-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb5c4c015ffb5db269000b
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf60a1b023f
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7a44407b7
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffb5c4c015ffb5db269000b

/-! # 最高人民法院关于扣押与拍卖船舶适用法律若干问题的规定：引用其他法律

按目标计一共 12 处。12 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国海事诉讼特别程序法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf60a1b023f`，2000-07-01 施行的现行文本）10 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf60a1b023f : List Ref :=
  [{ fromArticle := 2, fromPara := 2, fromItem := 0, piece := 1, text := "第二十九条", target := .article 29 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第二十九条", target := .article 29 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第七十六条第二款", target := .para 76 2 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第十九条", target := .article 19 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十一条", target := .article 111 },
   { fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十四条", target := .article 114 },
   { fromArticle := 20, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十六条第二款", target := .para 116 2 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十六条第一款", target := .para 116 1 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第一百一十九条第二款", target := .para 119 2 },
   { fromArticle := 22, fromPara := 2, fromItem := 0, piece := 1, text := "第二十三条第二款", target := .para 23 2 }]

/-- 《中华人民共和国海事诉讼特别程序法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf60a1b023f_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf60a1b023f.skeleton to_D_2c909fdd678bf17901678bf60a1b023f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf60a1b023f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb5c4c015ffb5db269000b.articles to_D_2c909fdd678bf17901678bf60a1b023f = true := by decide +kernel

/-- 引用《中华人民共和国拍卖法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7a44407b7`，2015-04-24 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_2c909fdd678bf17901678bf7a44407b7 : List Ref :=
  [{ fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第四十五条", target := .article 45 }]

/-- 《中华人民共和国拍卖法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf7a44407b7_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7a44407b7.skeleton to_D_2c909fdd678bf17901678bf7a44407b7 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf7a44407b7_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb5c4c015ffb5db269000b.articles to_D_2c909fdd678bf17901678bf7a44407b7 = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 23, fromPara := 1, fromItem := 0, piece := 1, text := "第十五章第七节", target := .chapterSection 2 15 7 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb5c4c015ffb5db269000b.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffb5c4c015ffb5db269000b
