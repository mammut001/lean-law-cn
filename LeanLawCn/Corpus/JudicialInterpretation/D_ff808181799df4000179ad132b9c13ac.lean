-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179ad132b9c13ac

/-! # 最高人民法院关于人民法院对注册商标权进行财产保全的解释

司法解释。最高人民法院，2020-12-29 公布，2021-01-01 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808181799df4000179ad132b9c13ac` 的官方 docx，SHA-256 `f99bac33c8f4c4c26dce70294b3770d3f268733b852da6af7abec042121a80e2`。

内部引用一共 0 处，按能否找到目标分成 `refs`（0 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["人民法院根据民事诉讼法有关规定采取财产保全措施时，需要对注册商标权进行保全的，应当向国家知识产权局商标局（以下简称商标局）发出协助执行通知书，载明要求商标局协助保全的注册商标的名称、注册人、注册证号码、保全期限以及协助执行保全的内容，包括禁止转让、注销注册商标、变更注册事项和办理商标权质押登记等事项。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["对注册商标权保全的期限一次不得超过一年，自商标局收到协助执行通知书之日起计算。如果仍然需要对该注册商标权继续采取保全措施的，人民法院应当在保全期限届满前向商标局重新发出协助执行通知书，要求继续保全。否则，视为自动解除对该注册商标权的财产保全。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["人民法院对已经进行保全的注册商标权，不得重复进行保全。"], []⟩] }

/-- 全部 3 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [0]), (2, [0]), (3, [0])]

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
  ["(2000年11月22日最高人民法院审判委员会",
   "第1144次会议通过，根据2020年12月23日最高人民法院",
   "审判委员会第1823次会议通过的《最高人民法院关于修改",
   "〈最高人民法院关于审理侵犯专利权纠纷案件应用法律若干",
   "问题的解释（二）〉等十八件知识产权类司法解释的决定》修正）",
   "为了正确实施对注册商标权的财产保全措施，避免重复保全，现就人民法院对注册商标权进行财产保全有关问题解释如下："]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于人民法院对注册商标权进行财产保全的解释", category := "司法解释",
    published := "2020-12-29", effective := "2021-01-01", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179ad132b9c13ac
