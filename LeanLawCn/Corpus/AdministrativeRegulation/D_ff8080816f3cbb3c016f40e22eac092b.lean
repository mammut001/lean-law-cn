-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40e22eac092b

/-! # 海关关衔标志式样和佩带办法

行政法规。国务院，2003-07-15 公布，2003-07-15 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff8080816f3cbb3c016f40e22eac092b` 的官方 docx，SHA-256 `d728635546702f54faecaa0ef5e9e2e4a820b48af9dba2ac68e4bfb63acdd016`。

内部引用一共 0 处，按能否找到目标分成 `refs`（0 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["根据《中华人民共和国海关关衔条例》的规定，制定本办法。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["海关工作人员佩带的关衔标志必须与所授予的关衔相符。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["海关关衔标志：海关总监、海关副总监关衔标志由橄榄叶环绕的海关关徽和五角星下衬五边形的星花组成；关务监督关衔标志由橄榄叶、星花和海关关徽组成；关务督察、关务督办、关务员关衔标志由横杠、星花和海关关徽组成。海关关衔标志为金色。"], []⟩] }

/-- 第4条 -/
def a4 : Article :=
  { num := 4, path := "",
    paras := [
    ⟨["关衔标志缀钉在肩章上，肩章为剑形，版面为黑色，分为硬肩章和软肩章。"], []⟩,
    ⟨["海关工作人员着制式上衣、制式大衣时，佩带硬肩章；着制式短袖衫、制式长袖衫、查验服时，佩带软肩章。"], []⟩] }

/-- 第5条 -/
def a5 : Article :=
  { num := 5, path := "",
    paras := [
    ⟨["海关总监关衔标志为一枚橄榄叶环绕的海关关徽和三枚星花；海关副总监关衔标志为一枚橄榄叶环绕的海关关徽和二枚星花。"], []⟩,
    ⟨["关务监督关衔标志为一枚橄榄叶和一枚海关关徽，一级关务监督关衔标志为三枚星花；二级关务监督关衔标志为二枚星花；三级关务监督关衔标志为一枚星花。"], []⟩,
    ⟨["关务督察关衔标志为三道横杠和一枚海关关徽，一级关务督察关衔标志为三枚星花；二级关务督察关衔标志为二枚星花；三级关务督察关衔标志为一枚星花。"], []⟩,
    ⟨["关务督办关衔标志为二道横杠和一枚海关关徽，一级关务督办关衔标志为三枚星花；二级关务督办关衔标志为二枚星花；三级关务督办关衔标志为一枚星花。"], []⟩,
    ⟨["关务员关衔标志为一道横杠和一枚海关关徽，一级关务员关衔标志为三枚星花；二级关务员关衔标志为二枚星花。"], []⟩] }

/-- 第6条 -/
def a6 : Article :=
  { num := 6, path := "",
    paras := [
    ⟨["海关工作人员晋升或者降低关衔的，由批准机关更换其关衔标志；取消或者不予保留关衔的，由批准机关收回其关衔标志。"], []⟩] }

/-- 第7条 -/
def a7 : Article :=
  { num := 7, path := "",
    paras := [
    ⟨["海关关衔标志由海关总署负责制作和管理。其他单位和个人不得制作、仿造、伪造、变造和买卖、使用关衔标志，也不得使用与关衔标志相类似的标志。"], []⟩] }

/-- 第8条 -/
def a8 : Article :=
  { num := 8, path := "",
    paras := [
    ⟨["本办法自公布之日起施行。"], []⟩,
    ⟨["附图："], []⟩,
    ⟨["海关关衔标志式样"], []⟩] }

/-- 全部 8 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3, a4, a5, a6, a7, a8]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [0]), (2, [0]), (3, [0]), (4, [0,0]), (5, [0,0,0,0,0]), (6, [0]), (7, [0]), (8, [0,0,0])]

/-- 骨架。 -/
def skeleton : Skeleton :=
  { entries := entries, books := 0,
    chapters := [] }

/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/
theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel

/-- 条号从第1条到第8条连续，没有缺号、重号，也没有“之几”。 -/
theorem numbering : articles.map Article.id = (List.range' 1 8).map (fun n => (⟨n, 0⟩ : ArtId)) := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["(2003年7月8日国务院第14次常务会议通过　2003年7月15日中华人民共和国国务院令第384号公布　自公布之日起施行)"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "海关关衔标志式样和佩带办法", category := "行政法规",
    published := "2003-07-15", effective := "2003-07-15", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f40e22eac092b
