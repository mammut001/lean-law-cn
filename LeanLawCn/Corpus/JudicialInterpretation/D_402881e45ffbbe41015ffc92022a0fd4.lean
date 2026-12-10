-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc92022a0fd4

/-! # 最高人民法院关于审理拐卖妇女案件适用法律有关问题的解释

司法解释。最高人民法院，2000-01-03 公布，2000-01-25 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffbbe41015ffc92022a0fd4` 的官方 docx，SHA-256 `5adae59e7a8d5fae6e1a760116601c9ae958b5c1d4d4666b513fa1471cbd53ea`。

内部引用一共 0 处，按能否找到目标分成 `refs`（0 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["刑法", "第二百四十条", "规定的拐卖妇女罪中的“妇女”，既包括具有中国国籍的妇女，也包括具有外国国籍和无国籍的妇女。被拐卖的外国妇女没有身份证明的，不影响对犯罪分子的定罪处罚。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["外国人或者无国籍人拐卖外国妇女到我国境内被查获的，应当根据刑法", "第六条", "的规定，适用我国刑法定罪处罚。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["对于外国籍被告人身份无法查明或者其国籍国拒绝提供有关身份证明，人民检察院根据刑事诉讼法", "第一百二十八条第二款", "的规定起诉的案件，人民法院应当依法受理。"], []⟩] }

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
  ["法释〔2000〕1号",
   "（1999年12月23日最高人民法院审判委员会第1094次会议通过　2000年1月3日最高人民法院公告公布　自2000年1月25日起施行）",
   "为依法惩治拐卖妇女的犯罪行为，根据刑法和刑事诉讼法的有关规定，现就审理拐卖妇女案件具体适用法律的有关问题解释如下："]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于审理拐卖妇女案件适用法律有关问题的解释", category := "司法解释",
    published := "2000-01-03", effective := "2000-01-25", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc92022a0fd4
