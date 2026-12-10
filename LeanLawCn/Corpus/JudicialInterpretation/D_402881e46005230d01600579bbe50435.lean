-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e46005230d01600579bbe50435

/-! # 最高人民法院关于裁判文书引用法律、法规等规范性法律文件的规定

司法解释。最高人民法院，2009-10-26 公布，2009-11-04 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e46005230d01600579bbe50435` 的官方 docx，SHA-256 `0ac923e399eef5eef7c76c929b1c19af6970e69565dd3c41ac4255f8a835191c`。

内部引用一共 4 处，按能否找到目标分成 `refs`（4 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["人民法院的裁判文书应当依法引用相关法律、法规等规范性法律文件作为裁判依据。引用时应当准确完整写明规范性法律文件的名称、条款序号，需要引用具体条文的，应当整条（款、项）引用。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["并列引用多个规范性法律文件的，引用顺序如下：法律及法律解释、行政法规、地方性法规、自治条例或者单行条例、司法解释。同时引用两部以上法律的，应当先引用基本法律，后引用其他法律。引用包括实体法和程序法的，先引用实体法，后引用程序法。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["刑事裁判文书应当引用法律、法律解释或者司法解释。刑事附带民事诉讼裁判文书引用规范性法律文件，同时适用", "本规定第四条", "规定。"], []⟩] }

/-- 第4条 -/
def a4 : Article :=
  { num := 4, path := "",
    paras := [
    ⟨["民事裁判文书应当引用法律、法律解释或者司法解释。对于应当适用的行政法规、地方性法规或者自治条例和单行条例，可以直接引用。"], []⟩] }

/-- 第5条 -/
def a5 : Article :=
  { num := 5, path := "",
    paras := [
    ⟨["行政裁判文书应当引用法律、法律解释、行政法规或者司法解释。对于应当适用的地方性法规、自治条例和单行条例、国务院或者国务院授权的部门公布的行政法规解释或者行政规章，可以直接引用。"], []⟩] }

/-- 第6条 -/
def a6 : Article :=
  { num := 6, path := "",
    paras := [
    ⟨["对于", "本规定第三条", "、", "第四条", "、", "第五条", "规定之外的规范性文件，根据审理案件的需要，经审查认定为合法有效的，可以作为裁判说理的依据。"], []⟩] }

/-- 第7条 -/
def a7 : Article :=
  { num := 7, path := "",
    paras := [
    ⟨["人民法院制作裁判文书确需引用的规范性法律文件之间存在冲突，根据立法法等有关法律规定无法选择适用的，应当依法提请有决定权的机关做出裁决，不得自行在裁判文书中认定相关规范性法律文件的效力。"], []⟩] }

/-- 第8条 -/
def a8 : Article :=
  { num := 8, path := "",
    paras := [
    ⟨["本院以前发布的司法解释与本规定不一致的，以本规定为准。"], []⟩] }

/-- 全部 8 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3, a4, a5, a6, a7, a8]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [0]), (2, [0]), (3, [0]), (4, [0]), (5, [0]), (6, [0]), (7, [0]), (8, [0])]

/-- 骨架。 -/
def skeleton : Skeleton :=
  { entries := entries, books := 0,
    chapters := [] }

/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/
theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel

/-- 条号从第1条到第8条连续，没有缺号、重号，也没有“之几”。 -/
theorem numbering : articles.map Article.id = (List.range' 1 8).map (fun n => (⟨n, 0⟩ : ArtId)) := by decide +kernel

/-- 内部引用（4 处），每一处都指向本文件中真实存在的条、款、项、编、章、节。 -/
def refs : List Ref :=
  [{ fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "本规定第四条", target := .article 4 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "本规定第三条", target := .article 3 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 3, text := "第四条", target := .article 4 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 5, text := "第五条", target := .article 5 }]

/-- 每一处引用都找得到目标。 -/
theorem refs_unresolved : unresolved skeleton refs = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refs_quoted : allQuoted articles refs = true := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔2009〕14号",
   "（2009年7月13日最高人民法院审判委员会第1470次会议通过　2009年10月26日最高人民法院公告公布　自2009年11月4日起施行）",
   "为进一步规范裁判文书引用法律、法规等规范性法律文件的工作，提高裁判质量，确保司法统一，维护法律权威，根据《中华人民共和国立法法》等法律规定，制定本规定。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于裁判文书引用法律、法规等规范性法律文件的规定", category := "司法解释",
    published := "2009-10-26", effective := "2009-11-04", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e46005230d01600579bbe50435
