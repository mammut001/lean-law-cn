-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e757ac0178006f0efe1b55
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80808177e757ac0178006f0efe1b55

/-! # 最高人民法院关于审理建设工程施工合同纠纷案件适用法律问题的解释（一）：引用其他法律

按目标计一共 9 处。9 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民法典》（`LeanLawCn.CivilCode`，2021-01-01 施行的现行文本）8 处，都找得到。其中 8 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_CivilCode : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "第一百五十三条第一款", target := .para 153 1 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 1, text := "第一百五十三条第一款", target := .para 153 1 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 3, text := "第七百九十一条第二款", target := .para 791 2 },
   { fromArticle := 1, fromPara := 2, fromItem := 0, piece := 5, text := "第三款", target := .para 791 3 },
   { fromArticle := 19, fromPara := 3, fromItem := 0, piece := 1, text := "第五百七十七条", target := .article 577 },
   { fromArticle := 35, fromPara := 1, fromItem := 0, piece := 1, text := "第八百零七条", target := .article 807 },
   { fromArticle := 36, fromPara := 1, fromItem := 0, piece := 1, text := "第八百零七条", target := .article 807 },
   { fromArticle := 44, fromPara := 1, fromItem := 0, piece := 1, text := "第五百三十五条", target := .article 535 }]

/-- 《中华人民共和国民法典》现行文本里，这些目标都找得到。 -/
theorem to_CivilCode_found : unresolved LeanLawCn.CivilCode.skeleton to_CivilCode = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_CivilCode_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e757ac0178006f0efe1b55.articles to_CivilCode = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）1 处，都找不到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d_missing : List Ref :=
  [{ fromArticle := 32, fromPara := 2, fromItem := 0, piece := 1, text := "第一百七十条第一款第三项", target := .item 170 1 3 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找不到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_missing_none : noneResolve LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_missing_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e757ac0178006f0efe1b55.articles to_D_ff8081818a21dc13018b425303b7086d_missing = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80808177e757ac0178006f0efe1b55
