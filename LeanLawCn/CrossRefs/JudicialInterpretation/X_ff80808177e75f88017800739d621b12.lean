-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e75f88017800739d621b12
import LeanLawCn.Corpus.Law.D_58d7569a322b4eca9b22feaa4f5d7d4f
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.LaborContractLaw.Skeleton

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80808177e75f88017800739d621b12

/-! # 最高人民法院关于审理劳动争议案件适用法律问题的解释（一）：引用其他法律

按目标计一共 21 处。21 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国劳动合同法》（`LeanLawCn.LaborContractLaw`，2013-07-01 施行的现行文本）12 处，都找得到。 -/
def to_LaborContractLaw : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 8, piece := 1, text := "第八十五条", target := .article 85 },
   { fromArticle := 13, fromPara := 1, fromItem := 0, piece := 1, text := "第三十条第二款", target := .para 30 2 },
   { fromArticle := 13, fromPara := 2, fromItem := 0, piece := 1, text := "第三十条第二款", target := .para 30 2 },
   { fromArticle := 34, fromPara := 2, fromItem := 0, piece := 1, text := "第十四条", target := .article 14 },
   { fromArticle := 41, fromPara := 1, fromItem := 0, piece := 1, text := "第二十八条", target := .article 28 },
   { fromArticle := 41, fromPara := 1, fromItem := 0, piece := 3, text := "第四十六条", target := .article 46 },
   { fromArticle := 41, fromPara := 1, fromItem := 0, piece := 5, text := "第四十七条", target := .article 47 },
   { fromArticle := 46, fromPara := 1, fromItem := 0, piece := 1, text := "第三十八条", target := .article 38 },
   { fromArticle := 47, fromPara := 1, fromItem := 0, piece := 1, text := "第三十九条", target := .article 39 },
   { fromArticle := 47, fromPara := 1, fromItem := 0, piece := 3, text := "第四十条", target := .article 40 },
   { fromArticle := 47, fromPara := 1, fromItem := 0, piece := 5, text := "第四十三条", target := .article 43 },
   { fromArticle := 50, fromPara := 1, fromItem := 0, piece := 1, text := "第四条", target := .article 4 }]

/-- 《中华人民共和国劳动合同法》现行文本里，这些目标都找得到。 -/
theorem to_LaborContractLaw_found : unresolved LeanLawCn.LaborContractLaw.skeleton to_LaborContractLaw = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_LaborContractLaw_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e75f88017800739d621b12.articles to_LaborContractLaw = true := by decide +kernel

/-- 引用《中华人民共和国仲裁法》（`LeanLawCn.Corpus.Law.D_58d7569a322b4eca9b22feaa4f5d7d4f`，2026-03-01 施行的现行文本）7 处，都找得到。其中 7 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_58d7569a322b4eca9b22feaa4f5d7d4f : List Ref :=
  [{ fromArticle := 13, fromPara := 1, fromItem := 0, piece := 3, text := "第十六条", target := .article 16 },
   { fromArticle := 13, fromPara := 3, fromItem := 0, piece := 1, text := "第十六条", target := .article 16 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 1, text := "第四十八条", target := .article 48 },
   { fromArticle := 21, fromPara := 1, fromItem := 0, piece := 3, text := "第四十九条", target := .article 49 },
   { fromArticle := 22, fromPara := 1, fromItem := 0, piece := 1, text := "第四十九条", target := .article 49 },
   { fromArticle := 51, fromPara := 1, fromItem := 0, piece := 1, text := "第十条", target := .article 10 },
   { fromArticle := 51, fromPara := 2, fromItem := 0, piece := 1, text := "第十条", target := .article 10 }]

/-- 《中华人民共和国仲裁法》现行文本里，这些目标都找得到。 -/
theorem to_D_58d7569a322b4eca9b22feaa4f5d7d4f_found : unresolved LeanLawCn.Corpus.Law.D_58d7569a322b4eca9b22feaa4f5d7d4f.skeleton to_D_58d7569a322b4eca9b22feaa4f5d7d4f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_58d7569a322b4eca9b22feaa4f5d7d4f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e75f88017800739d621b12.articles to_D_58d7569a322b4eca9b22feaa4f5d7d4f = true := by decide +kernel

/-- 引用《中华人民共和国仲裁法》（`LeanLawCn.Corpus.Law.D_58d7569a322b4eca9b22feaa4f5d7d4f`，2026-03-01 施行的现行文本）1 处，都找不到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_58d7569a322b4eca9b22feaa4f5d7d4f_missing : List Ref :=
  [{ fromArticle := 19, fromPara := 1, fromItem := 0, piece := 1, text := "第四十七条第一项", target := .itemOfArticle 47 1 }]

/-- 《中华人民共和国仲裁法》现行文本里，这些目标都找不到。 -/
theorem to_D_58d7569a322b4eca9b22feaa4f5d7d4f_missing_none : noneResolve LeanLawCn.Corpus.Law.D_58d7569a322b4eca9b22feaa4f5d7d4f.skeleton to_D_58d7569a322b4eca9b22feaa4f5d7d4f_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_58d7569a322b4eca9b22feaa4f5d7d4f_missing_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e75f88017800739d621b12.articles to_D_58d7569a322b4eca9b22feaa4f5d7d4f_missing = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）1 处，都找得到。其中 1 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 24, fromPara := 1, fromItem := 0, piece := 1, text := "第二百三十七条", target := .article 237 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e75f88017800739d621b12.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80808177e75f88017800739d621b12
