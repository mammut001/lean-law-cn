-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817e8f9846017e9af53ccc00d2

/-! # 最高人民法院关于人民法院司法拍卖房产竞买人资格若干问题的规定

司法解释。最高人民法院，2021-12-17 公布，2022-01-01 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff8081817e8f9846017e9af53ccc00d2` 的官方 docx，SHA-256 `833e0cc149ce1f62898cc22eb45225276283cd4e5413d05dace10ce5891e157e`。

内部引用一共 1 处，按能否找到目标分成 `refs`（1 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["人民法院组织的司法拍卖房产活动，受房产所在地限购政策约束的竞买人申请参与竞拍的，人民法院不予准许。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["人民法院组织司法拍卖房产活动时，发布的拍卖公告载明竞买人必须具备购房资格及其相应法律后果等内容，竞买人申请参与竞拍的，应当承诺具备购房资格及自愿承担法律后果。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["人民法院在司法拍卖房产成交后、向买受人出具成交裁定书前，应当审核买受人提交的自其申请参与竞拍到成交裁定书出具时具备购房资格的证明材料；经审核买受人不符合持续具备购房资格条件，买受人请求出具拍卖成交裁定书的，人民法院不予准许。"], []⟩] }

/-- 第4条 -/
def a4 : Article :=
  { num := 4, path := "",
    paras := [
    ⟨["买受人虚构购房资格参与司法拍卖房产活动且拍卖成交，当事人、利害关系人以违背公序良俗为由主张该拍卖行为无效的，人民法院应予支持。"], []⟩,
    ⟨["依据", "前款", "规定，买受人虚构购房资格导致拍卖行为无效的，应当依法承担赔偿责任。"], []⟩] }

/-- 第5条 -/
def a5 : Article :=
  { num := 5, path := "",
    paras := [
    ⟨["司法拍卖房产出现流拍等无法正常处置情形，不具备购房资格的申请执行人等当事人请求以该房抵债的，人民法院不予支持。"], []⟩] }

/-- 第6条 -/
def a6 : Article :=
  { num := 6, path := "",
    paras := [
    ⟨["人民法院组织的司法拍卖房产活动，竞买人虚构购房资格或者当事人之间恶意串通，侵害他人合法权益或者逃避履行法律文书确定的义务的，人民法院应当根据情节轻重予以罚款、拘留；构成犯罪的，依法追究刑事责任。"], []⟩] }

/-- 第7条 -/
def a7 : Article :=
  { num := 7, path := "",
    paras := [
    ⟨["除前六条规定的情形外，人民法院组织司法拍卖房产活动的其他事宜，适用《最高人民法院关于人民法院网络司法拍卖若干问题的规定》《最高人民法院关于人民法院民事执行中拍卖、变卖财产的规定》以及《最高人民法院关于适用〈中华人民共和国民事诉讼法〉的解释》的有关规定。"], []⟩] }

/-- 第8条 -/
def a8 : Article :=
  { num := 8, path := "",
    paras := [
    ⟨["人民法院组织司法变卖房产活动的，参照适用本规定。"], []⟩] }

/-- 第9条 -/
def a9 : Article :=
  { num := 9, path := "",
    paras := [
    ⟨["本规定自2022年1月1日起施行。"], []⟩,
    ⟨["施行前最高人民法院公布的司法解释与本规定不一致的，以本规定为准。"], []⟩] }

/-- 全部 9 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3, a4, a5, a6, a7, a8, a9]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [0]), (2, [0]), (3, [0]), (4, [0,0]), (5, [0]), (6, [0]), (7, [0]), (8, [0]), (9, [0,0])]

/-- 骨架。 -/
def skeleton : Skeleton :=
  { entries := entries, books := 0,
    chapters := [] }

/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/
theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel

/-- 条号从第1条到第9条连续，没有缺号、重号，也没有“之几”。 -/
theorem numbering : articles.map Article.id = (List.range' 1 9).map (fun n => (⟨n, 0⟩ : ArtId)) := by decide +kernel

/-- 内部引用（1 处），每一处都指向本文件中真实存在的条、款、项、编、章、节。 -/
def refs : List Ref :=
  [{ fromArticle := 4, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 4 1 }]

/-- 每一处引用都找得到目标。 -/
theorem refs_unresolved : unresolved skeleton refs = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refs_quoted : allQuoted articles refs = true := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔2021〕18号",
   "（2021年9月16日最高人民法院审判委员会第1846次会议通过，现予公布，自2022年1月1日起施行）",
   "为了进一步规范人民法院司法拍卖房产行为，保护当事人合法权益，维护社会和经济秩序，依照《中华人民共和国民法典》《中华人民共和国民事诉讼法》等法律规定，结合司法实践，制定本规定。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于人民法院司法拍卖房产竞买人资格若干问题的规定", category := "司法解释",
    published := "2021-12-17", effective := "2022-01-01", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817e8f9846017e9af53ccc00d2
