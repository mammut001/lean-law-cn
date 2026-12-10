-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f41260ca619e7

/-! # 国务院关于职工工作时间的规定

行政法规。国务院，1995-03-25 公布，数据库未标注施行日期；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff8080816f3cbb3c016f41260ca619e7` 的官方 docx，SHA-256 `4b9bf55d1c6fd68de189e10ecf543861ed7d3dff9c85172a2c4aacb0a9bd4f82`。

内部引用一共 1 处，按能否找到目标分成 `refs`（1 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["为了合理安排职工的工作和休息时间，维护职工的休息权利，调动职工的积极性，促进社会主义现代化建设事业的发展，根据宪法有关规定，制定本规定。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["本规定适用于在中华人民共和国境内的国家机关、社会团体、企业事业单位以及其他组织的职工。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["职工每日工作8小时，每周工作40小时。"], []⟩] }

/-- 第4条 -/
def a4 : Article :=
  { num := 4, path := "",
    paras := [
    ⟨["在特殊条件下从事劳动和有特殊情况，需要适当缩短工作时间的，按照国家有关规定执行。"], []⟩] }

/-- 第5条 -/
def a5 : Article :=
  { num := 5, path := "",
    paras := [
    ⟨["因工作性质或者生产特点的限制，不能实行每日工作8小时、每周工作40小时标准工时制度的，按照国家有关规定，可以实行其他工作和休息办法。"], []⟩] }

/-- 第6条 -/
def a6 : Article :=
  { num := 6, path := "",
    paras := [
    ⟨["任何单位和个人不得擅自延长职工工作时间。因特殊情况和紧急任务确需延长工作时间的，按照国家有关规定执行。"], []⟩] }

/-- 第7条 -/
def a7 : Article :=
  { num := 7, path := "",
    paras := [
    ⟨["国家机关、事业单位实行统一的工作时间，星期六和星期日为周休息日。"], []⟩,
    ⟨["企业和不能实行", "前款", "规定的统一工作时间的事业单位，可以根据实际情况灵活安排周休息日。"], []⟩] }

/-- 第8条 -/
def a8 : Article :=
  { num := 8, path := "",
    paras := [
    ⟨["本规定由劳动部、人事部负责解释；实施办法由劳动部、人事部制定。"], []⟩] }

/-- 第9条 -/
def a9 : Article :=
  { num := 9, path := "",
    paras := [
    ⟨["本规定自1995年5月1日起施行。1995年5月1日施行有困难的企业、事业单位，可以适当延期；但是，事业单位最迟应当自1996年1月1日起施行，企业最迟应当自1997年5月1日起施行。"], []⟩] }

/-- 全部 9 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3, a4, a5, a6, a7, a8, a9]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [0]), (2, [0]), (3, [0]), (4, [0]), (5, [0]), (6, [0]), (7, [0,0]), (8, [0]), (9, [0])]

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
  [{ fromArticle := 7, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 7 1 }]

/-- 每一处引用都找得到目标。 -/
theorem refs_unresolved : unresolved skeleton refs = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refs_quoted : allQuoted articles refs = true := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["(1994年2月3日中华人民共和国国务院令第146号发布　根据1995年3月25日《国务院关于修改〈国务院关于职工工作时间的规定〉的决定》修订)"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "国务院关于职工工作时间的规定", category := "行政法规",
    published := "1995-03-25", effective := "", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f41260ca619e7
