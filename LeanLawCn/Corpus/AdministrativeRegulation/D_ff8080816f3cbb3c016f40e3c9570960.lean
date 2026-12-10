-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40e3c9570960

/-! # 中华人民共和国国库券条例

行政法规。国务院，2011-01-08 公布，数据库未标注施行日期；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff8080816f3cbb3c016f40e3c9570960` 的官方 docx，SHA-256 `c5530cf332f2127413f3e9a314d370b2d5f046b9284791fd6ec6798916691e81`。

内部引用一共 0 处，按能否找到目标分成 `refs`（0 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["为了筹集社会资金，进行社会主义现代化建设，制定本条例。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["国库券的发行对象是：居民个人、个体工商户、企业、事业单位、机关、社会团体和其他组织。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["国库券以人民币元为计算单位。"], []⟩] }

/-- 第4条 -/
def a4 : Article :=
  { num := 4, path := "",
    paras := [
    ⟨["每年国库券的发行数额、利率、偿还期等，经国务院确定后，由财政部予以公告。"], []⟩] }

/-- 第5条 -/
def a5 : Article :=
  { num := 5, path := "",
    paras := [
    ⟨["国库券发行采取承购包销、认购等方式。"], []⟩,
    ⟨["国家下达的国库券发行计划，应当按期完成。"], []⟩] }

/-- 第6条 -/
def a6 : Article :=
  { num := 6, path := "",
    paras := [
    ⟨["国库券按期偿还本金。国库券利息在偿还本金时一次付给，不计复利。"], []⟩] }

/-- 第7条 -/
def a7 : Article :=
  { num := 7, path := "",
    paras := [
    ⟨["国库券的发行和还本付息事宜，在各级人民政府统一领导下，由财政部门和中国人民银行组织有关部门多渠道办理。"], []⟩] }

/-- 第8条 -/
def a8 : Article :=
  { num := 8, path := "",
    paras := [
    ⟨["国库券可以用于抵押，但是不得作为货币流通。"], []⟩] }

/-- 第9条 -/
def a9 : Article :=
  { num := 9, path := "",
    paras := [
    ⟨["国库券可以转让，但是应当在国家批准的交易场所办理。"], []⟩] }

/-- 第10条 -/
def a10 : Article :=
  { num := 10, path := "",
    paras := [
    ⟨["发行国库券筹集的资金，由国务院统一安排使用。"], []⟩] }

/-- 第11条 -/
def a11 : Article :=
  { num := 11, path := "",
    paras := [
    ⟨["对伪造国库券的，依法追究刑事责任。"], []⟩,
    ⟨["对倒卖国库券的，按照投机倒把论处。(2011年1月8日删除)"], []⟩] }

/-- 第12条 -/
def a12 : Article :=
  { num := 12, path := "",
    paras := [
    ⟨["国库券的利息收入享受免税待遇。"], []⟩] }

/-- 第13条 -/
def a13 : Article :=
  { num := 13, path := "",
    paras := [
    ⟨["本条例由财政部负责解释。实施细则由财政部商中国人民银行制定。"], []⟩] }

/-- 第14条 -/
def a14 : Article :=
  { num := 14, path := "",
    paras := [
    ⟨["本条例自发布之日起施行。"], []⟩] }

/-- 全部 14 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [0]), (2, [0]), (3, [0]), (4, [0]), (5, [0,0]), (6, [0]), (7, [0]), (8, [0]), (9, [0]), (10, [0]), (11, [0,0]), (12, [0]),
   (13, [0]), (14, [0])]

/-- 骨架。 -/
def skeleton : Skeleton :=
  { entries := entries, books := 0,
    chapters := [] }

/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/
theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel

/-- 条号从第1条到第14条连续，没有缺号、重号，也没有“之几”。 -/
theorem numbering : articles.map Article.id = (List.range' 1 14).map (fun n => (⟨n, 0⟩ : ArtId)) := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["(1992年3月18日中华人民共和国国务院令第95号发布　根据2011年1月8日《国务院关于废止和修改部分行政法规的决定》修订)"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "中华人民共和国国库券条例", category := "行政法规",
    published := "2011-01-08", effective := "", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40e3c9570960
