-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e9784016f41e4c09b014b
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf6c79904fb

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3e9784016f41e4c09b014b

/-! # 教师资格条例：引用其他法律

按目标计一共 3 处。3 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国教师法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf6c79904fb`，2009-08-27 施行的现行文本）3 处，都找得到。其中 3 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_2c909fdd678bf17901678bf6c79904fb : List Ref :=
  [{ fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第十条第二款", target := .para 10 2 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第十一条", target := .article 11 },
   { fromArticle := 18, fromPara := 1, fromItem := 0, piece := 1, text := "第十四条", target := .article 14 }]

/-- 《中华人民共和国教师法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf6c79904fb_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf6c79904fb.skeleton to_D_2c909fdd678bf17901678bf6c79904fb = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf6c79904fb_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e9784016f41e4c09b014b.articles to_D_2c909fdd678bf17901678bf6c79904fb = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3e9784016f41e4c09b014b
