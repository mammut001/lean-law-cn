-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f411849b516c7
import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4098806604fc
import LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f411849b516c7

/-! # 著作权集体管理条例：引用其他法律

按目标计一共 9 处。9 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国著作权法》（`LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557`，2021-06-01 施行的现行文本）3 处，都找得到。其中 3 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808081752b7d430175e4766bab1557 : List Ref :=
  [{ fromArticle := 25, fromPara := 1, fromItem := 0, piece := 1, text := "第二十三条", target := .article 23 },
   { fromArticle := 25, fromPara := 1, fromItem := 0, piece := 9, text := "第四十四条", target := .article 44 },
   { fromArticle := 47, fromPara := 1, fromItem := 0, piece := 1, text := "第二十三条", target := .article 23 }]

/-- 《中华人民共和国著作权法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808081752b7d430175e4766bab1557_found : unresolved LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557.skeleton to_D_ff808081752b7d430175e4766bab1557 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808081752b7d430175e4766bab1557_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f411849b516c7.articles to_D_ff808081752b7d430175e4766bab1557 = true := by decide +kernel

/-- 引用《中华人民共和国著作权法》（`LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557`，2021-06-01 施行的现行文本）5 处，都找不到。其中 5 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808081752b7d430175e4766bab1557_missing : List Ref :=
  [{ fromArticle := 25, fromPara := 1, fromItem := 0, piece := 3, text := "第三十三条第二款", target := .para 33 2 },
   { fromArticle := 25, fromPara := 1, fromItem := 0, piece := 5, text := "第四十条第三款", target := .para 40 3 },
   { fromArticle := 25, fromPara := 1, fromItem := 0, piece := 7, text := "第四十三条第二款", target := .para 43 2 },
   { fromArticle := 47, fromPara := 1, fromItem := 0, piece := 3, text := "第三十三条第二款", target := .para 33 2 },
   { fromArticle := 47, fromPara := 1, fromItem := 0, piece := 5, text := "第四十条第三款", target := .para 40 3 }]

/-- 《中华人民共和国著作权法》现行文本里，这些目标都找不到。 -/
theorem to_D_ff808081752b7d430175e4766bab1557_missing_none : noneResolve LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557.skeleton to_D_ff808081752b7d430175e4766bab1557_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808081752b7d430175e4766bab1557_missing_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f411849b516c7.articles to_D_ff808081752b7d430175e4766bab1557_missing = true := by decide +kernel

/-- 引用《中华人民共和国著作权法实施条例》（`LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4098806604fc`，2013-01-30 施行的现行文本）1 处，都找得到。 -/
def to_D_ff8080816f3cbb3c016f4098806604fc : List Ref :=
  [{ fromArticle := 47, fromPara := 1, fromItem := 0, piece := 7, text := "《中华人民共和国著作权法实施条例》第三十二条", target := .article 32 }]

/-- 《中华人民共和国著作权法实施条例》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f3cbb3c016f4098806604fc_found : unresolved LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4098806604fc.skeleton to_D_ff8080816f3cbb3c016f4098806604fc = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f3cbb3c016f4098806604fc_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f411849b516c7.articles to_D_ff8080816f3cbb3c016f4098806604fc = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f411849b516c7
