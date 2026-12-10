-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_2c90e5bb65c68cfd0167f2b56b244e4b
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf714ae05c3
import LeanLawCn.Corpus.Law.D_58d7569a322b4eca9b22feaa4f5d7d4f
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_2c90e5bb65c68cfd0167f2b56b244e4b

/-! # 最高人民法院关于审理仲裁司法审查案件若干问题的规定：引用其他法律

按目标计一共 7 处。6 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

没写成定理的：数据库现行文件里没有这个名字 1 处。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国涉外民事关系法律适用法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf714ae05c3`，2011-04-01 施行的现行文本）2 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf714ae05c3 : List Ref :=
  [{ fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国涉外民事关系法律适用法》第十八条", target := .article 18 },
   { fromArticle := 15, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国涉外民事关系法律适用法》第十八条", target := .article 18 }]

/-- 《中华人民共和国涉外民事关系法律适用法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf714ae05c3_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf714ae05c3.skeleton to_D_2c909fdd678bf17901678bf714ae05c3 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf714ae05c3_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_2c90e5bb65c68cfd0167f2b56b244e4b.articles to_D_2c909fdd678bf17901678bf714ae05c3 = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）2 处，都找得到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 17, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国民事诉讼法》第二百三十七条", target := .article 237 },
   { fromArticle := 17, fromPara := 2, fromItem := 0, piece := 1, text := "《中华人民共和国民事诉讼法》第二百七十四条", target := .article 274 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_2c90e5bb65c68cfd0167f2b56b244e4b.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）1 处，都找不到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d_missing : List Ref :=
  [{ fromArticle := 18, fromPara := 1, fromItem := 0, piece := 2, text := "《中华人民共和国民事诉讼法》第二百三十七条第二款第六项", target := .item 237 2 6 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找不到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_missing_none : noneResolve LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_missing_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_2c90e5bb65c68cfd0167f2b56b244e4b.articles to_D_ff8081818a21dc13018b425303b7086d_missing = true := by decide +kernel

/-- 引用《中华人民共和国仲裁法》（`LeanLawCn.Corpus.Law.D_58d7569a322b4eca9b22feaa4f5d7d4f`，2026-03-01 施行的现行文本）1 处，都找不到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_58d7569a322b4eca9b22feaa4f5d7d4f_missing : List Ref :=
  [{ fromArticle := 18, fromPara := 1, fromItem := 0, piece := 0, text := "《中华人民共和国仲裁法》第五十八条第一款第六项", target := .item 58 1 6 }]

/-- 《中华人民共和国仲裁法》现行文本里，这些目标都找不到。 -/
theorem to_D_58d7569a322b4eca9b22feaa4f5d7d4f_missing_none : noneResolve LeanLawCn.Corpus.Law.D_58d7569a322b4eca9b22feaa4f5d7d4f.skeleton to_D_58d7569a322b4eca9b22feaa4f5d7d4f_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_58d7569a322b4eca9b22feaa4f5d7d4f_missing_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_2c90e5bb65c68cfd0167f2b56b244e4b.articles to_D_58d7569a322b4eca9b22feaa4f5d7d4f_missing = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_2c90e5bb65c68cfd0167f2b56b244e4b
