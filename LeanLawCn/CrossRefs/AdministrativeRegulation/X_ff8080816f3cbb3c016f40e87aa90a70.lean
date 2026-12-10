-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40e87aa90a70
import LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557

namespace LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f40e87aa90a70

/-! # 广播电台电视台播放录音制品支付报酬暂行办法：引用其他法律

按目标计一共 2 处。2 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国著作权法》（`LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557`，2021-06-01 施行的现行文本）2 处，都找得到。其中 2 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff808081752b7d430175e4766bab1557 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国著作权法》(以下称著作权法)第四十四条", target := .article 44 },
   { fromArticle := 2, fromPara := 3, fromItem := 0, piece := 1, text := "第四十四条", target := .article 44 }]

/-- 《中华人民共和国著作权法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff808081752b7d430175e4766bab1557_found : unresolved LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557.skeleton to_D_ff808081752b7d430175e4766bab1557 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff808081752b7d430175e4766bab1557_quoted : allQuoted LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40e87aa90a70.articles to_D_ff808081752b7d430175e4766bab1557 = true := by decide +kernel

end LeanLawCn.CrossRefs.AdministrativeRegulation.X_ff8080816f3cbb3c016f40e87aa90a70
