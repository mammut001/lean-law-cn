-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f410ef8881436

/-! # 关于军民合用机场使用管理的若干暂行规定

行政法规。国务院，1985-12-30 公布，数据库未标注施行日期；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff8080816f3cbb3c016f410ef8881436` 的官方 docx，SHA-256 `e4566f64208e2517cadb688dc98f71becbb1d98dd3ea720b3da96c7b18ac4a06`。

内部引用一共 0 处，按能否找到目标分成 `refs`（0 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["为加强军民合用机场(以下简称机场)的统一使用管理，确保飞行安全，充分发挥现有机场的使用效率，从国家整体利益出发，既利于民用航空事业的发展，又保证军队战备、训练顺利进行，特制定本规定。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["机场的使用管理，原则上由机场产权单位负责，可根据双方需要和实际情况，划分区域，分区管理。场区建设，由产权单位统一规划，军民航专用设施应尽量分开修建，自成体系，自行管理。非产权单位在机场内(不含自征土地)修(扩)建永久性设施，应征得产权单位同意。非产权单位在机场内(不含自征土地)的一切固定建筑设施如不再使用时，可按质作价移交给机场产权单位使用(专用设备除外)，但不得出租、转借或转让给与本场飞行业务无直接关系的单位。机场的土地属国家所有，由机场产权单位统一规划使用，任何单位不得擅自处理。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["机场允许起降的机型，应根据机场道面的承载能力，按国内有关规定并参照国际有关标准，由军民航双方商定。对符合条件的飞机，产权单位应允许使用。对超出道面承载能力的飞机，非紧急特殊情况，不准使用。"], []⟩] }

/-- 第4条 -/
def a4 : Article :=
  { num := 4, path := "",
    paras := [
    ⟨["机场场道的翻修和维护，原则上由产权单位负责。因超过道面承载能力或其它意外原因造成机场损坏，进行修复所需的经费、材料，由造成损坏的单位负责。"], []⟩] }

/-- 第5条 -/
def a5 : Article :=
  { num := 5, path := "",
    paras := [
    ⟨["机场扩建、翻修的设计和施工由产权单位统一规划，投资单位组织招标。机场扩建、翻修后，产权不变，但应保证投资单位使用，不收取场道工程折旧费。"], []⟩] }

/-- 第6条 -/
def a6 : Article :=
  { num := 6, path := "",
    paras := [
    ⟨["机场使用和管理细则，由产权单位牵头，与有关单位共同制定，各方均应严格遵守。"], []⟩] }

/-- 第7条 -/
def a7 : Article :=
  { num := 7, path := "",
    paras := [
    ⟨["军民双方应签订机场合用协议，明确合用项目、设施和规模等，实行经济核算，合理收费。收费的范围、标准、方法，由财政部、总后勤部联合制定。"], []⟩] }

/-- 第8条 -/
def a8 : Article :=
  { num := 8, path := "",
    paras := [
    ⟨["凡经批准开放的机场，可采用国际民航组织和国内现行标准所规定的地面导航标志和夜航灯光设施，由使用单位投资装设。"], []⟩] }

/-- 第9条 -/
def a9 : Article :=
  { num := 9, path := "",
    paras := [
    ⟨["凡需新辟军民合用机场，按国办发(1985)49号文件规定办理。"], []⟩] }

/-- 第10条 -/
def a10 : Article :=
  { num := 10, path := "",
    paras := [
    ⟨["本规定由总参谋部、国家经委负责解释。"], []⟩] }

/-- 第11条 -/
def a11 : Article :=
  { num := 11, path := "",
    paras := [
    ⟨["本规定自发布之日起施行。"], []⟩] }

/-- 全部 11 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [0]), (2, [0]), (3, [0]), (4, [0]), (5, [0]), (6, [0]), (7, [0]), (8, [0]), (9, [0]), (10, [0]), (11, [0])]

/-- 骨架。 -/
def skeleton : Skeleton :=
  { entries := entries, books := 0,
    chapters := [] }

/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/
theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel

/-- 条号从第1条到第11条连续，没有缺号、重号，也没有“之几”。 -/
theorem numbering : articles.map Article.id = (List.range' 1 11).map (fun n => (⟨n, 0⟩ : ArtId)) := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["(1985年12月30日)"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "关于军民合用机场使用管理的若干暂行规定", category := "行政法规",
    published := "1985-12-30", effective := "", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f410ef8881436
