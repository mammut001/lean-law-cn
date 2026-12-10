-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817a9a35ae017abcb567301afa
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f21669bcd1abd
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d

namespace LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081817a9a35ae017abcb567301afa

/-! # 人民检察院民事诉讼监督规则：引用其他法律

按目标计一共 18 处。18 处认出了被引法律和条款，到它在数据库里的现行文本中查找，按被引法律分组：找得到的放在 `to_…`，找不到的放在 `to_…_missing`，各有定理。

注意：找得到只说明现行文本里有这个条（款、项）。被引法律如果在引用之后修改过，同一个条号说的可能已经是别的内容。 -/

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）8 处，都找得到。其中 8 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d : List Ref :=
  [{ fromArticle := 12, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国民事诉讼法》第四十四条", target := .article 44 },
   { fromArticle := 19, fromPara := 1, fromItem := 1, piece := 1, text := "《中华人民共和国民事诉讼法》第二百零九条第一款", target := .para 209 1 },
   { fromArticle := 27, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国民事诉讼法》第二百零九条第一款", target := .para 209 1 },
   { fromArticle := 29, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国民事诉讼法》第二百零九条第一款", target := .para 209 1 },
   { fromArticle := 64, fromPara := 1, fromItem := 3, piece := 1, text := "《中华人民共和国民事诉讼法》第五十五条", target := .article 55 },
   { fromArticle := 74, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国民事诉讼法》第二百条", target := .article 200 },
   { fromArticle := 90, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国民事诉讼法》第二百条", target := .article 200 },
   { fromArticle := 90, fromPara := 1, fromItem := 0, piece := 3, text := "第二百零八条", target := .article 208 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_found : unresolved LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817a9a35ae017abcb567301afa.articles to_D_ff8081818a21dc13018b425303b7086d = true := by decide +kernel

/-- 引用《中华人民共和国民事诉讼法》（`LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d`，2024-01-01 施行的现行文本）9 处，都找不到。其中 9 处：这个现行版本是在本文件公布之后才施行的。 -/
def to_D_ff8081818a21dc13018b425303b7086d_missing : List Ref :=
  [{ fromArticle := 14, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国民事诉讼法》第四十四条第二款", target := .para 44 2 },
   { fromArticle := 76, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国民事诉讼法》第二百条第一项", target := .itemOfArticle 200 1 },
   { fromArticle := 76, fromPara := 2, fromItem := 0, piece := 5, text := "《中华人民共和国民事诉讼法》第二百条第一项", target := .itemOfArticle 200 1 },
   { fromArticle := 77, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国民事诉讼法》第二百条第二项", target := .itemOfArticle 200 2 },
   { fromArticle := 78, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国民事诉讼法》第二百条第六项", target := .itemOfArticle 200 6 },
   { fromArticle := 79, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国民事诉讼法》第二百条第七项", target := .itemOfArticle 200 7 },
   { fromArticle := 80, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国民事诉讼法》第二百条第九项", target := .itemOfArticle 200 9 },
   { fromArticle := 98, fromPara := 1, fromItem := 0, piece := 0, text := "《中华人民共和国民事诉讼法》第二百零八条第三款", target := .para 208 3 },
   { fromArticle := 99, fromPara := 1, fromItem := 0, piece := 0, text := "《中华人民共和国民事诉讼法》第二百零八条第三款", target := .para 208 3 }]

/-- 《中华人民共和国民事诉讼法》现行文本里，这些目标都找不到。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_missing_none : noneResolve LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.skeleton to_D_ff8081818a21dc13018b425303b7086d_missing = true := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8081818a21dc13018b425303b7086d_missing_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817a9a35ae017abcb567301afa.articles to_D_ff8081818a21dc13018b425303b7086d_missing = true := by decide +kernel

/-- 引用《中华人民共和国法官法》（`LeanLawCn.Corpus.Law.D_ff8080816f135f46016f21669bcd1abd`，2019-10-01 施行的现行文本）1 处，都找得到。 -/
def to_D_ff8080816f135f46016f21669bcd1abd : List Ref :=
  [{ fromArticle := 101, fromPara := 1, fromItem := 0, piece := 1, text := "《中华人民共和国法官法》第四十六条", target := .article 46 }]

/-- 《中华人民共和国法官法》现行文本里，这些目标都找得到。 -/
theorem to_D_ff8080816f135f46016f21669bcd1abd_found : unresolved LeanLawCn.Corpus.Law.D_ff8080816f135f46016f21669bcd1abd.skeleton to_D_ff8080816f135f46016f21669bcd1abd = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem to_D_ff8080816f135f46016f21669bcd1abd_quoted : allQuoted LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817a9a35ae017abcb567301afa.articles to_D_ff8080816f135f46016f21669bcd1abd = true := by decide +kernel

end LeanLawCn.CrossRefs.JudicialInterpretation.X_ff8081817a9a35ae017abcb567301afa
