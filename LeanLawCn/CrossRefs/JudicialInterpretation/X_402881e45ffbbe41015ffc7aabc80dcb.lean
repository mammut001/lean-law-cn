-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc7aabc80dcb
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177ccd29d894ded
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffc7aabc80dcb

/-! # 最高人民法院关于审理企业破产案件若干问题的规定：引用其他法律

按目标计一共 17 处。3 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

没写成定理的：数据库现行文件里没有这个名字 12 处，引的是已废止的法律 2 处。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）2 处，都找得到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第三十九条", target := .article 39 },
   { fromArticle := 24, fromPara := 1, fromItem := 0, piece := 1, text := "第七十六条", target := .article 76 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc7aabc80dcb.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 引用《最高人民法院关于民事诉讼证据的若干规定》（`LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177ccd29d894ded`，2020-05-01 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808081777d0c940177ccd29d894ded : List Ref :=
  [{ fromArticle := 83, fromPara := 1, fromItem := 0, piece := 1, text := "《关于民事诉讼证据的若干规定》第二十七条", target := .article 27 }]

/-- 《最高人民法院关于民事诉讼证据的若干规定》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808081777d0c940177ccd29d894ded_found : unresolved LeanLawCn.Corpus.JudicialInterpretation.D_ff808081777d0c940177ccd29d894ded.skeleton to_D_ff808081777d0c940177ccd29d894ded = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808081777d0c940177ccd29d894ded_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc7aabc80dcb.articles to_D_ff808081777d0c940177ccd29d894ded = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffc7aabc80dcb
