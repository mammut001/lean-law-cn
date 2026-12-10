-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_ff808181862ee02d01863a5b52143c38

/-! # 最高人民法院关于涉外民商事案件管辖若干问题的规定

司法解释。最高人民法院，2022-11-14 公布，2023-01-01 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808181862ee02d01863a5b52143c38` 的官方 docx，SHA-256 `9e4ea6b1c4ae91e013c4cd43253fb8cd4942182ce777934fb0a3de4e99d89f36`。

内部引用一共 3 处，按能否找到目标分成 `refs`（3 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["基层人民法院管辖第一审涉外民商事案件，法律、司法解释另有规定的除外。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["中级人民法院管辖下列第一审涉外民商事案件:"], [["（一）争议标的额大的涉外民商事案件。"]]⟩,
    ⟨["北京、天津、上海、江苏、浙江、福建、山东、广东、重庆辖区中级人民法院，管辖诉讼标的额人民币4000万元以上（包含本数）的涉外民商事案件；"], []⟩,
    ⟨["河北、山西、内蒙古、辽宁、吉林、黑龙江、安徽、江西、河南、湖北、湖南、广西、海南、四川、贵州、云南、西藏、陕西、甘肃、青海、宁夏、新疆辖区中级人民法院，解放军各战区、总直属军事法院，新疆维吾尔自治区高级人民法院生产建设兵团分院所辖各中级人民法院，管辖诉讼标的额人民币2000万元以上（包含本数）的涉外民商事案件。"], [["（二）案情复杂或者一方当事人人数众多的涉外民商事案件。"], ["（三）其他在本辖区有重大影响的涉外民商事案件。"]]⟩,
    ⟨["法律、司法解释对中级人民法院管辖第一审涉外民商事案件另有规定的，依照相关规定办理。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["高级人民法院管辖诉讼标的额人民币50亿元以上（包含本数）或者其他在本辖区有重大影响的第一审涉外民商事案件。"], []⟩] }

/-- 第4条 -/
def a4 : Article :=
  { num := 4, path := "",
    paras := [
    ⟨["高级人民法院根据本辖区的实际情况，认为确有必要的，经报最高人民法院批准，可以指定一个或数个基层人民法院、中级人民法院分别对", "本规定第一条", "、", "第二条", "规定的第一审涉外民商事案件实行跨区域集中管辖。"], []⟩,
    ⟨["依据", "前款", "规定实行跨区域集中管辖的，高级人民法院应及时向社会公布该基层人民法院、中级人民法院相应的管辖区域。"], []⟩] }

/-- 第5条 -/
def a5 : Article :=
  { num := 5, path := "",
    paras := [
    ⟨["涉外民商事案件由专门的审判庭或合议庭审理。"], []⟩] }

/-- 第6条 -/
def a6 : Article :=
  { num := 6, path := "",
    paras := [
    ⟨["涉外海事海商纠纷案件、涉外知识产权纠纷案件、涉外生态环境损害赔偿纠纷案件以及涉外环境民事公益诉讼案件，不适用本规定。"], []⟩] }

/-- 第7条 -/
def a7 : Article :=
  { num := 7, path := "",
    paras := [
    ⟨["涉及香港、澳门特别行政区和台湾地区的民商事案件参照适用本规定。"], []⟩] }

/-- 第8条 -/
def a8 : Article :=
  { num := 8, path := "",
    paras := [
    ⟨["本规定自2023年1月1日起施行。本规定施行后受理的案件适用本规定。"], []⟩] }

/-- 第9条 -/
def a9 : Article :=
  { num := 9, path := "",
    paras := [
    ⟨["本院以前发布的司法解释与本规定不一致的，以本规定为准。"], []⟩] }

/-- 全部 9 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3, a4, a5, a6, a7, a8, a9]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [0]), (2, [1,0,2,0]), (3, [0]), (4, [0,0]), (5, [0]), (6, [0]), (7, [0]), (8, [0]), (9, [0])]

/-- 骨架。 -/
def skeleton : Skeleton :=
  { entries := entries, books := 0,
    chapters := [] }

/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/
theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel

/-- 条号从第1条到第9条连续，没有缺号、重号，也没有“之几”。 -/
theorem numbering : articles.map Article.id = (List.range' 1 9).map (fun n => (⟨n, 0⟩ : ArtId)) := by decide +kernel

/-- 内部引用（3 处），每一处都指向本文件中真实存在的条、款、项、编、章、节。 -/
def refs : List Ref :=
  [{ fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "本规定第一条", target := .article 1 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 3, text := "第二条", target := .article 2 },
   { fromArticle := 4, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 4 1 }]

/-- 每一处引用都找得到目标。 -/
theorem refs_unresolved : unresolved skeleton refs = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refs_quoted : allQuoted articles refs = true := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔2022〕18号",
   "（2022年8月16日最高人民法院审判委员会第1872次会议通过，自2023年1月1日起施行）",
   "为依法保护中外当事人合法权益，便利当事人诉讼，进一步提升涉外民商事审判质效，根据《中华人民共和国民事诉讼法》的规定，结合审判实践，制定本规定。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于涉外民商事案件管辖若干问题的规定", category := "司法解释",
    published := "2022-11-14", effective := "2023-01-01", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_ff808181862ee02d01863a5b52143c38
