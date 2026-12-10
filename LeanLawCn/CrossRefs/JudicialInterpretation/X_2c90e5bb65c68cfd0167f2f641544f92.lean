-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_2c90e5bb65c68cfd0167f2f641544f92
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf8688a0a5f
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_2c90e5bb65c68cfd0167f2f641544f92

/-! # 最高人民法院关于公证债权文书执行若干问题的规定：引用其他法律

按目标计一共 2 处。2 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国公证法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf8688a0a5f`，2018-01-01 施行的现行文本）1 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf8688a0a5f : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第三十七条第一款", target := .para 37 1 }]

/-- 《中华人民共和国公证法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf8688a0a5f_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf8688a0a5f.skeleton to_D_2c909fdd678bf17901678bf8688a0a5f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf8688a0a5f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_2c90e5bb65c68cfd0167f2f641544f92.articles to_D_2c909fdd678bf17901678bf8688a0a5f = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）1 处，都找不到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d_missing : List Ref :=
  [{ fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "第二百三十八条第二款", target := .para 238 2 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找不到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_missing_none : noneResolve LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_missing_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_2c90e5bb65c68cfd0167f2f641544f92.articles to_D_ff8081818a21dc13018b425303b7086d_missing = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_2c90e5bb65c68cfd0167f2f641544f92
