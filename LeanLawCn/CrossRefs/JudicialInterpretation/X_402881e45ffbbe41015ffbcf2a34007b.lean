-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbcf2a34007b
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf73ebd064f
import LeanLawCn.Corpus.Law.D_ff80818197af9ccc0197b159c38a0408

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffbcf2a34007b

/-! # 最高人民法院关于审理发生在我国管辖海域相关案件若干问题的规定（一）：引用其他法律

按目标计一共 2 处。2 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国出境入境管理法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf73ebd064f`，2013-07-01 施行的现行文本）1 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf73ebd064f : List Ref :=
  [{ fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第六十四条", target := .article 64 }]

/-- 《中华人民共和国出境入境管理法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf73ebd064f_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf73ebd064f.skeleton to_D_2c909fdd678bf17901678bf73ebd064f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf73ebd064f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbcf2a34007b.articles to_D_2c909fdd678bf17901678bf73ebd064f = true := by decide +kernel

/-- 引用《中华人民共和国治安管理处罚法》（`LeanLawCn.Corpus.Law.D_ff80818197af9ccc0197b159c38a0408`，2026-01-01 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff80818197af9ccc0197b159c38a0408 : List Ref :=
  [{ fromArticle := 4, fromPara := 1, fromItem := 0, piece := 3, text := "第一百零二条", target := .article 102 }]

/-- 《中华人民共和国治安管理处罚法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff80818197af9ccc0197b159c38a0408_found : unresolved LeanLawCn.Corpus.Law.D_ff80818197af9ccc0197b159c38a0408.skeleton to_D_ff80818197af9ccc0197b159c38a0408 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff80818197af9ccc0197b159c38a0408_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbcf2a34007b.articles to_D_ff80818197af9ccc0197b159c38a0408 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffbcf2a34007b
