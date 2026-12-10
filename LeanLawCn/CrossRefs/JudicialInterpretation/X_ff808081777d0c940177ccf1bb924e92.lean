-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177ccf1bb924e92
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808081777d0c940177ccf1bb924e92

/-! # 最高人民法院关于审理侵犯商业秘密民事案件适用法律若干问题的规定：引用其他法律

按目标计一共 16 处。16 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国反不正当竞争法》（`LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437`，2025-10-15 施行的现行文本）5 处，都找得到。其中 5 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808181971552b40197b1016efc5437 : List Ref :=
  [{ fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第九条第一款", target := .para 9 1 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "第九条", target := .article 9 },
   { fromArticle := 10, fromPara := 1, fromItem := 0, piece := 1, text := "第九条第一款", target := .para 9 1 },
   { fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第九条", target := .article 9 },
   { fromArticle := 16, fromPara := 1, fromItem := 0, piece := 1, text := "第十七条", target := .article 17 }]

/-- 《中华人民共和国反不正当竞争法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181971552b40197b1016efc5437_found : unresolved LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437.skeleton to_D_ff808181971552b40197b1016efc5437 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181971552b40197b1016efc5437_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177ccf1bb924e92.articles to_D_ff808181971552b40197b1016efc5437 = true := by decide +kernel

/-- 引用《中华人民共和国反不正当竞争法》（`LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437`，2025-10-15 施行的现行文本）8 处，都找不到。其中 8 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808181971552b40197b1016efc5437_missing : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第九条第四款", target := .para 9 4 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 1, text := "第九条第四款", target := .para 9 4 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第九条第四款", target := .para 9 4 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第九条第四款", target := .para 9 4 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第九条第四款", target := .para 9 4 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第九条第三款", target := .para 9 3 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第三十二条第二款", target := .para 32 2 },
   { fromArticle := 20, fromPara := 2, fromItem := 0, piece := 1, text := "第十七条第四款", target := .para 17 4 }]

/-- 《中华人民共和国反不正当竞争法》现行文本里，这些目标都找不到。 -/
theorem to_D_ff808181971552b40197b1016efc5437_missing_none : noneResolve LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437.skeleton to_D_ff808181971552b40197b1016efc5437_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181971552b40197b1016efc5437_missing_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177ccf1bb924e92.articles to_D_ff808181971552b40197b1016efc5437_missing = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）3 处，都找得到。其中 3 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 15, fromPara := 2, fromItem := 0, piece := 2, text := "第一百条", target := .article 100 },
   { fromArticle := 15, fromPara := 2, fromItem := 0, piece := 4, text := "第一百零一条", target := .article 101 },
   { fromArticle := 21, fromPara := 2, fromItem := 0, piece := 3, text := "第一百一十一条", target := .article 111 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177ccf1bb924e92.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808081777d0c940177ccf1bb924e92
