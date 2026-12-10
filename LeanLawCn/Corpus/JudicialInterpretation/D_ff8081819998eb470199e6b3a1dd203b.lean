-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819998eb470199e6b3a1dd203b

/-! # 最高人民法院关于互联网法院案件管辖的规定

司法解释。最高人民法院，2025-09-29 公布，2025-11-01 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff8081819998eb470199e6b3a1dd203b` 的官方 docx，SHA-256 `ec25424f62f5feddacc0247f67d8f21a36c415122eab57a224b5cc53372b54de`。

内部引用一共 2 处，按能否找到目标分成 `refs`（2 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["互联网法院集中管辖所在市辖区内应当由基层人民法院受理的下列第一审案件："], [["（一）网络数据权属、侵权、合同纠纷；"], ["（二）网络个人信息保护、隐私权纠纷；"], ["（三）网络虚拟财产权属、侵权、合同纠纷；"], ["（四）网络不正当竞争纠纷；"], ["（五）网络域名权属、侵权、合同纠纷；"], ["（六）通过电子商务平台签订或者履行网络购物合同产生的纠纷；"], ["（七）签订、履行行为均在网络上完成的网络服务合同纠纷；"], ["（八）因行政机关作出网络数据监管、网络个人信息保护监管、网络不正当竞争监管、网络交易管理、网络信息服务管理等行政行为产生的行政纠纷；"], ["（九）检察机关提起的网络公益诉讼案件。"]]⟩,
    ⟨["符合", "前款", "规定的涉外民事案件以及涉香港、澳门特别行政区和台湾地区的民事案件，由互联网法院管辖。"], []⟩,
    ⟨["经最高人民法院批准，相关高级人民法院可以指定互联网法院管辖其他特定类型的网络民事、行政案件。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["对于", "本规定第一条", "确定的合同及其他财产权益民事纠纷，当事人可以依法协议约定与争议有实际联系地点的互联网法院管辖。"], []⟩,
    ⟨["当事人之间采取格式条款形式约定案件由互联网法院管辖的，应当符合法律及司法解释关于格式条款的规定。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["当事人对互联网法院作出的判决、裁定提起上诉的案件，由互联网法院所在地的中级人民法院审理。所在地设有多个中级人民法院的，由高级人民法院指定的中级人民法院审理。"], []⟩,
    ⟨["上诉案件属于专门人民法院管辖范围的，由相应的专门人民法院审理。"], []⟩] }

/-- 第4条 -/
def a4 : Article :=
  { num := 4, path := "",
    paras := [
    ⟨["本规定自2025年11月1日起施行。本规定施行前已经受理的案件由原受理人民法院继续审理。"], []⟩,
    ⟨["此前发布的司法解释与本规定不一致的，以本规定为准。"], []⟩] }

/-- 全部 4 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3, a4]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [9,0,0]), (2, [0,0]), (3, [0,0]), (4, [0,0])]

/-- 骨架。 -/
def skeleton : Skeleton :=
  { entries := entries, books := 0,
    chapters := [] }

/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/
theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel

/-- 条号从第1条到第4条连续，没有缺号、重号，也没有“之几”。 -/
theorem numbering : articles.map Article.id = (List.range' 1 4).map (fun n => (⟨n, 0⟩ : ArtId)) := by decide +kernel

/-- 内部引用（2 处），每一处都指向本文件中真实存在的条、款、项、编、章、节。 -/
def refs : List Ref :=
  [{ fromArticle := 1, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 1 1 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "本规定第一条", target := .article 1 }]

/-- 每一处引用都找得到目标。 -/
theorem refs_unresolved : unresolved skeleton refs = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refs_quoted : allQuoted articles refs = true := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔2025〕14号",
   "（2025年9月15日最高人民法院审判委员会第1957次会议通过，自2025年11月1日起施行）",
   "为加强互联网法院建设，优化完善互联网法院的案件管辖，进一步发挥互联网法院司法便民利民、公正高效便捷解纷、强化网络空间依法治理、服务保障数字经济健康发展的功能作用，根据《中华人民共和国民事诉讼法》、《中华人民共和国行政诉讼法》等规定，结合审判工作实际，制定本规定。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于互联网法院案件管辖的规定", category := "司法解释",
    published := "2025-09-29", effective := "2025-11-01", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819998eb470199e6b3a1dd203b
