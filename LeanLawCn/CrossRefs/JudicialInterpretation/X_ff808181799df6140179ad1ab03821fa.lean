-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ad1ab03821fa
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f217645451b35

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df6140179ad1ab03821fa

/-! # 最高人民法院关于审理商标案件有关管辖和法律适用范围问题的解释：引用其他法律

按目标计一共 20 处。19 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

没写成定理的：说的是修改前的版本 1 处。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国商标法》（`LeanLawCn.Corpus.Law.D_ff8080816f135f46016f217645451b35`，2019-11-01 施行的现行文本）17 处，都找得到。 -/
def to_D_ff8080816f135f46016f217645451b35 : List Ref :=
  [{ fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "第四条", target := .article 4 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 3, text := "第五条", target := .article 5 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 5, text := "第八条", target := .article 8 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 7, text := "第九条第一款", target := .para 9 1 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 9, text := "第十条第一款", target := .para 10 1 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 11, text := "第十条第二款", target := .para 10 2 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 13, text := "第十一条", target := .article 11 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 15, text := "第十二条", target := .article 12 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 17, text := "第十三条", target := .article 13 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 19, text := "第十五条", target := .article 15 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 21, text := "第十六条", target := .article 16 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 23, text := "第二十四条", target := .article 24 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 25, text := "第二十五条", target := .article 25 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 27, text := "第三十一条", target := .article 31 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 1, text := "第五十七条", target := .article 57 },
   { fromArticle := 7, fromPara := 1, fromItem := 0, piece := 3, text := "第五十八条", target := .article 58 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "第五十六条", target := .article 56 }]

/-- 《中华人民共和国商标法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f135f46016f217645451b35_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f135f46016f217645451b35.skeleton to_D_ff8080816f135f46016f217645451b35 = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f135f46016f217645451b35_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ad1ab03821fa.articles to_D_ff8080816f135f46016f217645451b35 = true := by decide +kernel

/-- 引用《中华人民共和国商标法》（`LeanLawCn.Corpus.Law.D_ff8080816f135f46016f217645451b35`，2019-11-01 施行的现行文本）2 处，都找不到。 -/
def to_D_ff8080816f135f46016f217645451b35_missing : List Ref :=
  [{ fromArticle := 6, fromPara := 1, fromItem := 0, piece := 3, text := "第四十一条第二款", target := .para 41 2 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 5, text := "第三款", target := .para 41 3 }]

/-- 《中华人民共和国商标法》现行文本里，这些目标都找不到。 -/
theorem to_D_ff8080816f135f46016f217645451b35_missing_none : noneResolve LeanLawCn.Corpus.Law.D_ff8080816f135f46016f217645451b35.skeleton to_D_ff8080816f135f46016f217645451b35_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f135f46016f217645451b35_missing_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ad1ab03821fa.articles to_D_ff8080816f135f46016f217645451b35_missing = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff808181799df6140179ad1ab03821fa
