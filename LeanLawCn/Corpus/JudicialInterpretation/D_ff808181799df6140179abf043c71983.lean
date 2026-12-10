-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179abf043c71983

/-! # 最高人民法院关于审理涉台民商事案件法律适用问题的规定

司法解释。最高人民法院，2020-12-29 公布，2021-01-01 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808181799df6140179abf043c71983` 的官方 docx，SHA-256 `71a168dacdc2fa9b130aa423670e71da7310cb10e3dac115c8cd511f5e8a78b3`。

内部引用一共 0 处，按能否找到目标分成 `refs`（0 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["人民法院审理涉台民商事案件，应当适用法律和司法解释的有关规定。"], []⟩,
    ⟨["根据法律和司法解释中选择适用法律的规则，确定适用台湾地区民事法律的，人民法院予以适用。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["台湾地区当事人在人民法院参与民事诉讼，与大陆当事人有同等的诉讼权利和义务，其合法权益受法律平等保护。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["根据本规定确定适用有关法律违反国家法律的基本原则或者社会公共利益的，不予适用。"], []⟩] }

/-- 全部 3 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [0,0]), (2, [0]), (3, [0])]

/-- 骨架。 -/
def skeleton : Skeleton :=
  { entries := entries, books := 0,
    chapters := [] }

/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/
theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel

/-- 条号从第1条到第3条连续，没有缺号、重号，也没有“之几”。 -/
theorem numbering : articles.map Article.id = (List.range' 1 3).map (fun n => (⟨n, 0⟩ : ArtId)) := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第1486次会议通过，根据2020年12月23日最高人民法院",
   "审判委员会第1823次会议通过的《最高人民法院关于修改",
   "〈最高人民法院关于破产企业国有划拨土地使用权应否列入破产财产等问题的批复〉等二十九件商事类司法解释的决定》修正）",
   "为正确审理涉台民商事案件，准确适用法律，维护当事人的合法权益，根据相关法律，制定本规定。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于审理涉台民商事案件法律适用问题的规定", category := "司法解释",
    published := "2020-12-29", effective := "2021-01-01", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179abf043c71983
