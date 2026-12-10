-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179b0ec79832cb7

/-! # 最高人民法院关于审理民事级别管辖异议案件若干问题的规定

司法解释。最高人民法院，2020-12-29 公布，2021-01-01 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808181799df6140179b0ec79832cb7` 的官方 docx，SHA-256 `d8bedfccdaf289b99357230b4a2a5d40541280e5b9672d870f9ae498835b8c43`。

内部引用一共 1 处，按能否找到目标分成 `refs`（1 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["被告在提交答辩状期间提出管辖权异议，认为受诉人民法院违反级别管辖规定，案件应当由上级人民法院或者下级人民法院管辖的，受诉人民法院应当审查，并在受理异议之日起十五日内作出裁定："], [["（一）异议不成立的，裁定驳回；"], ["（二）异议成立的，裁定移送有管辖权的人民法院。"]]⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["在管辖权异议裁定作出前，原告申请撤回起诉，受诉人民法院作出准予撤回起诉裁定的，对管辖权异议不再审查，并在裁定书中一并写明。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["提交答辩状期间届满后，原告增加诉讼请求金额致使案件标的额超过受诉人民法院级别管辖标准，被告提出管辖权异议，请求由上级人民法院管辖的，人民法院应当按照", "本规定第一条", "审查并作出裁定。"], []⟩] }

/-- 第4条 -/
def a4 : Article :=
  { num := 4, path := "",
    paras := [
    ⟨["对于应由上级人民法院管辖的第一审民事案件，下级人民法院不得报请上级人民法院交其审理。"], []⟩] }

/-- 第5条 -/
def a5 : Article :=
  { num := 5, path := "",
    paras := [
    ⟨["被告以受诉人民法院同时违反级别管辖和地域管辖规定为由提出管辖权异议的，受诉人民法院应当一并作出裁定。"], []⟩] }

/-- 第6条 -/
def a6 : Article :=
  { num := 6, path := "",
    paras := [
    ⟨["当事人未依法提出管辖权异议，但受诉人民法院发现其没有级别管辖权的，应当将案件移送有管辖权的人民法院审理。"], []⟩] }

/-- 第7条 -/
def a7 : Article :=
  { num := 7, path := "",
    paras := [
    ⟨["对人民法院就级别管辖异议作出的裁定，当事人不服提起上诉的，第二审人民法院应当依法审理并作出裁定。"], []⟩] }

/-- 第8条 -/
def a8 : Article :=
  { num := 8, path := "",
    paras := [
    ⟨["对于将案件移送上级人民法院管辖的裁定，当事人未提出上诉，但受移送的上级人民法院认为确有错误的，可以依职权裁定撤销。"], []⟩] }

/-- 第9条 -/
def a9 : Article :=
  { num := 9, path := "",
    paras := [
    ⟨["经最高人民法院批准的第一审民事案件级别管辖标准的规定，应当作为审理民事级别管辖异议案件的依据。"], []⟩] }

/-- 第10条 -/
def a10 : Article :=
  { num := 10, path := "",
    paras := [
    ⟨["本规定施行前颁布的有关司法解释与本规定不一致的，以本规定为准。"], []⟩] }

/-- 全部 10 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3, a4, a5, a6, a7, a8, a9, a10]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [2]), (2, [0]), (3, [0]), (4, [0]), (5, [0]), (6, [0]), (7, [0]), (8, [0]), (9, [0]), (10, [0])]

/-- 骨架。 -/
def skeleton : Skeleton :=
  { entries := entries, books := 0,
    chapters := [] }

/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/
theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel

/-- 条号从第1条到第10条连续，没有缺号、重号，也没有“之几”。 -/
theorem numbering : articles.map Article.id = (List.range' 1 10).map (fun n => (⟨n, 0⟩ : ArtId)) := by decide +kernel

/-- 内部引用（1 处），每一处都指向本文件中真实存在的条、款、项、编、章、节。 -/
def refs : List Ref :=
  [{ fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "本规定第一条", target := .article 1 }]

/-- 每一处引用都找得到目标。 -/
theorem refs_unresolved : unresolved skeleton refs = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refs_quoted : allQuoted articles refs = true := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["为正确审理民事级别管辖异议案件，依法维护诉讼秩序和当事人的合法权益，根据《中华人民共和国民事诉讼法》的规定，结合审判实践，制定本规定。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于审理民事级别管辖异议案件若干问题的规定", category := "司法解释",
    published := "2020-12-29", effective := "2021-01-01", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179b0ec79832cb7
