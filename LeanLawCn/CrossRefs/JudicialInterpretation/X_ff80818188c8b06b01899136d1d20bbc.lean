-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818188c8b06b01899136d1d20bbc
import LeanLawCn.Corpus.JudicialInterpretation.D_2c90e5bb65c68cfd0167f37924825035
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80818188c8b06b01899136d1d20bbc

/-! # 最高人民法院关于审理司法赔偿案件适用请求时效制度若干问题的解释：引用其他法律

按目标计一共 12 处。12 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国国家赔偿法》（`LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f`，2013-01-01 施行的现行文本）10 处，都找得到。 -/
def to_D_2c909fdd678bf17901678bf74c26069f : List Ref :=
  [{ fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第十七条第一项、第二项、第三项", target := .itemOfArticle 17 1 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第十七条第一项、第二项、第三项", target := .itemOfArticle 17 2 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "第十七条第一项、第二项、第三项", target := .itemOfArticle 17 3 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第十七条第四项、第五项", target := .itemOfArticle 17 4 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "第十七条第四项、第五项", target := .itemOfArticle 17 5 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "第十八条第一项", target := .itemOfArticle 18 1 },
   { fromArticle := 4, fromPara := 3, fromItem := 0, piece := 1, text := "第十八条第二项", target := .itemOfArticle 18 2 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第三十八条", target := .article 38 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "第三十九条第一款", target := .para 39 1 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第三十九条第二款", target := .para 39 2 }]

/-- 《中华人民共和国国家赔偿法》现行文本里，这些目标都找得到。 -/
theorem to_D_2c909fdd678bf17901678bf74c26069f_found : unresolved LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f.skeleton to_D_2c909fdd678bf17901678bf74c26069f = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c909fdd678bf17901678bf74c26069f_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818188c8b06b01899136d1d20bbc.articles to_D_2c909fdd678bf17901678bf74c26069f = true := by decide +kernel

/-- 引用《最高人民法院、最高人民检察院关于办理刑事赔偿案件适用法律若干问题的解释》（`LeanLawCn.Corpus.JudicialInterpretation.D_2c90e5bb65c68cfd0167f37924825035`，2016-01-01 施行的现行文本）2 处，都找得到。 -/
def to_D_2c90e5bb65c68cfd0167f37924825035 : List Ref :=
  [{ fromArticle := 2, fromPara := 2, fromItem := 0, piece := 1, text := "《最高人民法院、最高人民检察院关于办理刑事赔偿案件适用法律若干问题的解释》第二条", target := .article 2 },
   { fromArticle := 4, fromPara := 2, fromItem := 0, piece := 1, text := "《最高人民法院、最高人民检察院关于办理刑事赔偿案件适用法律若干问题的解释》第三条", target := .article 3 }]

/-- 《最高人民法院、最高人民检察院关于办理刑事赔偿案件适用法律若干问题的解释》现行文本里，这些目标都找得到。 -/
theorem to_D_2c90e5bb65c68cfd0167f37924825035_found : unresolved LeanLawCn.Corpus.JudicialInterpretation.D_2c90e5bb65c68cfd0167f37924825035.skeleton to_D_2c90e5bb65c68cfd0167f37924825035 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_2c90e5bb65c68cfd0167f37924825035_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff80818188c8b06b01899136d1d20bbc.articles to_D_2c90e5bb65c68cfd0167f37924825035 = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff80818188c8b06b01899136d1d20bbc
