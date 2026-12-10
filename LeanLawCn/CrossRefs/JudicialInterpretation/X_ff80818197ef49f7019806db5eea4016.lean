-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818197ef49f7019806db5eea4016
import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e98bd016f41f2862e0211
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f
import LeanLawCn.Corpus.Law.D_ff8081818a21e6c3018a508d491a0c98

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80818197ef49f7019806db5eea4016

/-! # 最高人民法院关于审理政府信息公开行政案件适用法律若干问题的解释：引用其他法律

按目标计一共 7 处。7 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国政府信息公开条例》（`LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e98bd016f41f2862e0211`，2019-05-15 施行的现行文本）4 处，都找得到。 -/
def to_D_ff8080816f3e98bd016f41f2862e0211 : List Ref :=
  [{ fromArticle := 1, fromPara := 1, fromItem := 2, piece := 1, text := "第十四条", target := .article 14 },
   { fromArticle := 1, fromPara := 1, fromItem := 2, piece := 3, text := "第十五条", target := .article 15 },
   { fromArticle := 1, fromPara := 1, fromItem := 2, piece := 5, text := "第十六条", target := .article 16 },
   { fromArticle := 4, fromPara := 3, fromItem := 0, piece := 1, text := "第四条", target := .article 4 }]

/-- 《中华人民共和国政府信息公开条例》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f3e98bd016f41f2862e0211_found : unresolved LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e98bd016f41f2862e0211.skeleton to_D_ff8080816f3e98bd016f41f2862e0211 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f3e98bd016f41f2862e0211_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818197ef49f7019806db5eea4016.articles to_D_ff8080816f3e98bd016f41f2862e0211 = true := by decide +kernel

/-- 引用《中华人民共和国行政诉讼法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f`，2017-07-01 施行的现行文本）2 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf858550a0f : List Ref :=
  [{ fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第二十五条第一款", target := .para 25 1 },
   { fromArticle := 13, fromPara := 2, fromItem := 0, piece := 1, text := "第五十六条", target := .article 56 }]

/-- 《中华人民共和国行政诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.skeleton to_D_2c909fdd678bf17901678bf858550a0f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf858550a0f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818197ef49f7019806db5eea4016.articles to_D_2c909fdd678bf17901678bf858550a0f = true := by decide +kernel

/-- 引用《中华人民共和国行政复议法》（`LeanLawCn.Corpus.Law.D_ff8081818a21e6c3018a508d491a0c98`，2024-01-01 施行的现行文本）1 处，都找得到。 -/
def to_D_ff8081818a21e6c3018a508d491a0c98 : List Ref :=
  [{ fromArticle := 10, fromPara := 2, fromItem := 1, piece := 1, text := "《中华人民共和国行政复议法》第二十三条第一款第四项", target := .item 23 1 4 }]

/-- 《中华人民共和国行政复议法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21e6c3018a508d491a0c98_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21e6c3018a508d491a0c98.skeleton to_D_ff8081818a21e6c3018a508d491a0c98 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21e6c3018a508d491a0c98_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818197ef49f7019806db5eea4016.articles to_D_ff8081818a21e6c3018a508d491a0c98 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80818197ef49f7019806db5eea4016
