-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbe2373b01a4

/-! # 最高人民法院关于审理拐卖妇女儿童犯罪案件具体应用法律若干问题的解释

司法解释。最高人民法院，2016-12-21 公布，2017-01-01 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffbbe41015ffbe2373b01a4` 的官方 docx，SHA-256 `7771decd4572acf1f7ce98034bc73ae0ab6bc925288ea347c8d733e81defc70a`。

内部引用一共 0 处，按能否找到目标分成 `refs`（0 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["对婴幼儿采取欺骗、利诱等手段使其脱离监护人或者看护人的，视为刑法", "第二百四十条第一款第（六）项", "规定的“偷盗婴幼儿”。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["医疗机构、社会福利机构等单位的工作人员以非法获利为目的，将所诊疗、护理、抚养的儿童出卖给他人的，以拐卖儿童罪论处。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["以介绍婚姻为名，采取非法扣押身份证件、限制人身自由等方式，或者利用妇女人地生疏、语言不通、孤立无援等境况，违背妇女意志，将其出卖给他人的，应当以拐卖妇女罪追究刑事责任。"], []⟩,
    ⟨["以介绍婚姻为名，与被介绍妇女串通骗取他人钱财，数额较大的，应当以诈骗罪追究刑事责任。"], []⟩] }

/-- 第4条 -/
def a4 : Article :=
  { num := 4, path := "",
    paras := [
    ⟨["在国家机关工作人员排查来历不明儿童或者进行解救时，将所收买的儿童藏匿、转移或者实施其他妨碍解救行为，经说服教育仍不配合的，属于刑法", "第二百四十一条第六款", "规定的“阻碍对其进行解救”。"], []⟩] }

/-- 第5条 -/
def a5 : Article :=
  { num := 5, path := "",
    paras := [
    ⟨["收买被拐卖的妇女，业已形成稳定的婚姻家庭关系，解救时被买妇女自愿继续留在当地共同生活的，可以视为“按照被买妇女的意愿，不阻碍其返回原居住地”。"], []⟩] }

/-- 第6条 -/
def a6 : Article :=
  { num := 6, path := "",
    paras := [
    ⟨["收买被拐卖的妇女、儿童后又组织、强迫卖淫或者组织乞讨、进行违反治安管理活动等构成其他犯罪的，依照数罪并罚的规定处罚。"], []⟩] }

/-- 第7条 -/
def a7 : Article :=
  { num := 7, path := "",
    paras := [
    ⟨["收买被拐卖的妇女、儿童，又以暴力、威胁方法阻碍国家机关工作人员解救被收买的妇女、儿童，或者聚众阻碍国家机关工作人员解救被收买的妇女、儿童，构成妨害公务罪、聚众阻碍解救被收买的妇女、儿童罪的，依照数罪并罚的规定处罚。"], []⟩] }

/-- 第8条 -/
def a8 : Article :=
  { num := 8, path := "",
    paras := [
    ⟨["出于结婚目的收买被拐卖的妇女，或者出于抚养目的收买被拐卖的儿童，涉及多名家庭成员、亲友参与的，对其中起主要作用的人员应当依法追究刑事责任。"], []⟩] }

/-- 第9条 -/
def a9 : Article :=
  { num := 9, path := "",
    paras := [
    ⟨["刑法", "第二百四十条", "、", "第二百四十一条", "规定的儿童，是指不满十四周岁的人。其中，不满一周岁的为婴儿，一周岁以上不满六周岁的为幼儿。"], []⟩] }

/-- 第10条 -/
def a10 : Article :=
  { num := 10, path := "",
    paras := [
    ⟨["本解释自2017年1月1日起施行。"], []⟩] }

/-- 全部 10 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3, a4, a5, a6, a7, a8, a9, a10]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [0]), (2, [0]), (3, [0,0]), (4, [0]), (5, [0]), (6, [0]), (7, [0]), (8, [0]), (9, [0]), (10, [0])]

/-- 骨架。 -/
def skeleton : Skeleton :=
  { entries := entries, books := 0,
    chapters := [] }

/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/
theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel

/-- 条号从第1条到第10条连续，没有缺号、重号，也没有“之几”。 -/
theorem numbering : articles.map Article.id = (List.range' 1 10).map (fun n => (⟨n, 0⟩ : ArtId)) := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔2016〕28号",
   "为依法惩治拐卖妇女、儿童犯罪，切实保障妇女、儿童的合法权益，维护家庭和谐与社会稳定，根据刑法有关规定，结合司法实践，现就审理此类案件具体应用法律的若干问题解释如下："]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于审理拐卖妇女儿童犯罪案件具体应用法律若干问题的解释", category := "司法解释",
    published := "2016-12-21", effective := "2017-01-01", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffbe2373b01a4
