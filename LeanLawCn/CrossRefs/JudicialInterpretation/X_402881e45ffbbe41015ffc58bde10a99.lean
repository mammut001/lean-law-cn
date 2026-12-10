-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc58bde10a99
import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081817b63b895017b7b071b6843c0
import LeanLawCn.Corpus.Law.D_ff8080817703add20177373df6a43e33

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffc58bde10a99

/-! # 最高人民法院关于审理涉及农村集体土地行政案件若干问题的规定：引用其他法律

按目标计一共 4 处。2 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

没写成定理的：引的是已废止的法律 1 处，数据库现行文件里没有这个名字 1 处。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国行政处罚法》（`LeanLawCn.Corpus.Law.D_ff8080817703add20177373df6a43e33`，2021-07-15 施行的现行文本）1 处，都找不到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8080817703add20177373df6a43e33_missing : List Ref :=
  [{ fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "第二十九条第二款", target := .para 29 2 }]

/-- 《中华人民共和国行政处罚法》现行文本里，这些目标都找不到。 -/
theorem to_D_ff8080817703add20177373df6a43e33_missing_none : noneResolve LeanLawCn.Corpus.Law.D_ff8080817703add20177373df6a43e33.skeleton to_D_ff8080817703add20177373df6a43e33_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080817703add20177373df6a43e33_missing_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc58bde10a99.articles to_D_ff8080817703add20177373df6a43e33_missing = true := by decide +kernel

/-- 引用《中华人民共和国土地管理法实施条例》（`LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081817b63b895017b7b071b6843c0`，2021-09-01 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081817b63b895017b7b071b6843c0 : List Ref :=
  [{ fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "第四十五条", target := .article 45 }]

/-- 《中华人民共和国土地管理法实施条例》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081817b63b895017b7b071b6843c0_found : unresolved LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081817b63b895017b7b071b6843c0.skeleton to_D_ff8081817b63b895017b7b071b6843c0 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081817b63b895017b7b071b6843c0_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc58bde10a99.articles to_D_ff8081817b63b895017b7b071b6843c0 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_402881e45ffbbe41015ffc58bde10a99
