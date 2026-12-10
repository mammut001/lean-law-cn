-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817e8f9846017e9b0773e70132

/-! # 最高人民法院关于仲裁司法审查案件报核问题的有关规定

司法解释。最高人民法院，2021-12-24 公布，2022-01-01 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff8081817e8f9846017e9b0773e70132` 的官方 docx，SHA-256 `33cc92c3daeca0bb1ee6ece40386a18bafebc10bb39a046c5744631de4596dac`。

内部引用一共 3 处，按能否找到目标分成 `refs`（3 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["本规定所称仲裁司法审查案件，包括下列案件："], [["（一）申请确认仲裁协议效力案件；"], ["（二）申请撤销我国内地仲裁机构的仲裁裁决案件；"], ["（三）申请执行我国内地仲裁机构的仲裁裁决案件；"], ["（四）申请认可和执行香港特别行政区、澳门特别行政区、台湾地区仲裁裁决案件；"], ["（五）申请承认和执行外国仲裁裁决案件；"], ["（六）其他仲裁司法审查案件。"]]⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["各中级人民法院或者专门人民法院办理涉外涉港澳台仲裁司法审查案件，经审查拟认定仲裁协议无效，不予执行或者撤销我国内地仲裁机构的仲裁裁决，不予认可和执行香港特别行政区、澳门特别行政区、台湾地区仲裁裁决，不予承认和执行外国仲裁裁决，应当向本辖区所属高级人民法院报核；高级人民法院经审查拟同意的，应当向最高人民法院报核。待最高人民法院审核后，方可依最高人民法院的审核意见作出裁定。"], []⟩,
    ⟨["各中级人民法院或者专门人民法院办理非涉外涉港澳台仲裁司法审查案件，经审查拟认定仲裁协议无效，不予执行或者撤销我国内地仲裁机构的仲裁裁决，应当向本辖区所属高级人民法院报核；待高级人民法院审核后，方可依高级人民法院的审核意见作出裁定。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["本规定第二条第二款", "规定的非涉外涉港澳台仲裁司法审查案件，高级人民法院经审查，拟同意中级人民法院或者专门人民法院以违背社会公共利益为由不予执行或者撤销我国内地仲裁机构的仲裁裁决的，应当向最高人民法院报核，待最高人民法院审核后，方可依最高人民法院的审核意见作出裁定。"], []⟩] }

/-- 第4条 -/
def a4 : Article :=
  { num := 4, path := "",
    paras := [
    ⟨["依据", "本规定第二条第二款", "由高级人民法院审核的案件，高级人民法院应当在作出审核意见之日起十五日内向最高人民法院报备。"], []⟩] }

/-- 第5条 -/
def a5 : Article :=
  { num := 5, path := "",
    paras := [
    ⟨["下级人民法院报请上级人民法院审核的案件，应当将书面报告和案件卷宗材料一并上报。书面报告应当写明审查意见及具体理由。"], []⟩] }

/-- 第6条 -/
def a6 : Article :=
  { num := 6, path := "",
    paras := [
    ⟨["上级人民法院收到下级人民法院的报核申请后，认为案件相关事实不清的，可以询问当事人或者退回下级人民法院补充查明事实后再报。"], []⟩] }

/-- 第7条 -/
def a7 : Article :=
  { num := 7, path := "",
    paras := [
    ⟨["上级人民法院应当以复函的形式将审核意见答复下级人民法院。"], []⟩] }

/-- 第8条 -/
def a8 : Article :=
  { num := 8, path := "",
    paras := [
    ⟨["在民事诉讼案件中，对于人民法院因涉及仲裁协议效力而作出的不予受理、驳回起诉、管辖权异议的裁定，当事人不服提起上诉，第二审人民法院经审查拟认定仲裁协议不成立、无效、失效、内容不明确无法执行的，须按照", "本规定第二条", "的规定逐级报核，待上级人民法院审核后，方可依上级人民法院的审核意见作出裁定。"], []⟩] }

/-- 第9条 -/
def a9 : Article :=
  { num := 9, path := "",
    paras := [
    ⟨["本规定自2018年1月1日起施行，本院以前发布的司法解释与本规定不一致的，以本规定为准。"], []⟩] }

/-- 全部 9 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3, a4, a5, a6, a7, a8, a9]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [6]), (2, [0,0]), (3, [0]), (4, [0]), (5, [0]), (6, [0]), (7, [0]), (8, [0]), (9, [0])]

/-- 骨架。 -/
def skeleton : Skeleton :=
  { entries := entries, books := 0,
    chapters := [] }

/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/
theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel

/-- 条号从第1条到第9条连续，没有缺号、重号，也没有“之几”。 -/
theorem numbering : articles.map Article.id = (List.range' 1 9).map (fun n => (⟨n, 0⟩ : ArtId)) := by decide +kernel

/-- 内部引用（3 处），每一处都指向本文件中真实存在的条、款、项、编、章、节。 -/
def refs : List Ref :=
  [{ fromArticle := 3, fromPara := 1, fromItem := 0, piece := 0, text := "本规定第二条第二款", target := .para 2 2 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "本规定第二条第二款", target := .para 2 2 },
   { fromArticle := 8, fromPara := 1, fromItem := 0, piece := 1, text := "本规定第二条", target := .article 2 }]

/-- 每一处引用都找得到目标。 -/
theorem refs_unresolved : unresolved skeleton refs = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refs_quoted : allQuoted articles refs = true := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["为正确审理仲裁司法审查案件，统一裁判尺度，依法保护当事人合法权益，保障仲裁发展，根据《中华人民共和国民事诉讼法》《中华人民共和国仲裁法》等法律规定，结合审判实践，制定本规定。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于仲裁司法审查案件报核问题的有关规定", category := "司法解释",
    published := "2021-12-24", effective := "2022-01-01", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817e8f9846017e9b0773e70132
