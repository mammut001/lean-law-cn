-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081818d736e08018dcf8f960f054d

/-! # 国务院关于经营者集中申报标准的规定

行政法规。国务院，2024-01-22 公布，2024-01-22 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff8081818d736e08018dcf8f960f054d` 的官方 docx，SHA-256 `9f27924728d681ea296569832d1c344b1a17b56a4368e0913308976bbe1ebd64`。

内部引用一共 3 处，按能否找到目标分成 `refs`（3 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["为了明确经营者集中的申报标准，根据《中华人民共和国反垄断法》，制定本规定。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["经营者集中是指下列情形："], [["（一）经营者合并；"], ["（二）经营者通过取得股权或者资产的方式取得对其他经营者的控制权；"], ["（三）经营者通过合同等方式取得对其他经营者的控制权或者能够对其他经营者施加决定性影响。"]]⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["经营者集中达到下列标准之一的，经营者应当事先向国务院反垄断执法机构申报，未申报的不得实施集中："], [["（一）参与集中的所有经营者上一会计年度在全球范围内的营业额合计超过120亿元人民币，并且其中至少两个经营者上一会计年度在中国境内的营业额均超过8亿元人民币；"], ["（二）参与集中的所有经营者上一会计年度在中国境内的营业额合计超过40亿元人民币，并且其中至少两个经营者上一会计年度在中国境内的营业额均超过8亿元人民币。"]]⟩,
    ⟨["营业额的计算，应当考虑银行、保险、证券、期货等特殊行业、领域的实际情况，具体办法由国务院反垄断执法机构会同国务院有关部门制定。"], []⟩] }

/-- 第4条 -/
def a4 : Article :=
  { num := 4, path := "",
    paras := [
    ⟨["经营者集中未达到", "本规定第三条", "规定的申报标准，但有证据证明该经营者集中具有或者可能具有排除、限制竞争效果的，国务院反垄断执法机构可以要求经营者申报。"], []⟩] }

/-- 第5条 -/
def a5 : Article :=
  { num := 5, path := "",
    paras := [
    ⟨["经营者未依照", "本规定第三条", "和", "第四条", "规定进行申报的，国务院反垄断执法机构应当依法进行调查。"], []⟩] }

/-- 第6条 -/
def a6 : Article :=
  { num := 6, path := "",
    paras := [
    ⟨["国务院反垄断执法机构应当根据经济发展情况，对本规定确定的申报标准的实施情况进行评估。"], []⟩] }

/-- 第7条 -/
def a7 : Article :=
  { num := 7, path := "",
    paras := [
    ⟨["本规定自公布之日起施行。"], []⟩] }

/-- 全部 7 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3, a4, a5, a6, a7]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [0]), (2, [3]), (3, [2,0]), (4, [0]), (5, [0]), (6, [0]), (7, [0])]

/-- 骨架。 -/
def skeleton : Skeleton :=
  { entries := entries, books := 0,
    chapters := [] }

/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/
theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel

/-- 条号从第1条到第7条连续，没有缺号、重号，也没有“之几”。 -/
theorem numbering : articles.map Article.id = (List.range' 1 7).map (fun n => (⟨n, 0⟩ : ArtId)) := by decide +kernel

/-- 内部引用（3 处），每一处都指向本文件中真实存在的条、款、项、编、章、节。 -/
def refs : List Ref :=
  [{ fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "本规定第三条", target := .article 3 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 1, text := "本规定第三条", target := .article 3 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 3, text := "第四条", target := .article 4 }]

/-- 每一处引用都找得到目标。 -/
theorem refs_unresolved : unresolved skeleton refs = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refs_quoted : allQuoted articles refs = true := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  []

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "国务院关于经营者集中申报标准的规定", category := "行政法规",
    published := "2024-01-22", effective := "2024-01-22", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.AdministrativeRegulation.D_ff8081818d736e08018dcf8f960f054d
