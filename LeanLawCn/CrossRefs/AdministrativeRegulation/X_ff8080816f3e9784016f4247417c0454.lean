-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e9784016f4247417c0454
import LeanLawCn.Corpus.Law.D_ff808181841250d10184281982050f7f

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3e9784016f4247417c0454

/-! # 中华人民共和国畜禽遗传资源进出境和对外合作研究利用审批办法：引用其他法律

按目标计一共 1 处。1 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国畜牧法》（`LeanLawCn.Corpus.Law.D_ff808181841250d10184281982050f7f`，2023-03-01 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808181841250d10184281982050f7f : List Ref :=
  [{ fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国畜牧法》第十一条", target := .article 11 }]

/-- 《中华人民共和国畜牧法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808181841250d10184281982050f7f_found : unresolved LeanLawCn.Corpus.Law.D_ff808181841250d10184281982050f7f.skeleton to_D_ff808181841250d10184281982050f7f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808181841250d10184281982050f7f_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e9784016f4247417c0454.articles to_D_ff808181841250d10184281982050f7f = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3e9784016f4247417c0454
