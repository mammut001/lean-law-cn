-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb5c4c015ffb805a440348

/-! # 最高人民法院、最高人民检察院关于办理非法制造、买卖、运输、储存毒鼠强等禁用剧毒化学品刑事案件具体应用法律若干问题的解释

司法解释。最高人民法院、最高人民检察院，2003-09-04 公布，2003-10-01 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffb5c4c015ffb805a440348` 的官方 docx，SHA-256 `cce9893c40dddf4d6db34b40edef113f323e9a2b5cc4cc5a71c41516891eac8a`。

内部引用一共 2 处，按能否找到目标分成 `refs`（2 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。

原文有 1 个表格，在 `tables` 里；正文里在表格的位置写“〔表N〕”。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["非法制造、买卖、运输、储存毒鼠强等禁用剧毒化学品，危害公共安全，具有下列情形之一的，依照刑法", "第一百二十五条", "的规定，以非法制造、买卖、运输、储存危险物质罪，处三年以上十年以下有期徒刑："], [["（一）非法制造、买卖、运输、储存原粉、原液、制剂50克以上，或者饵料2千克以上的；"], ["（二）在非法制造、买卖、运输、储存过程中致人重伤、死亡或者造成公私财产损失10万元以上的。"]]⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["非法制造、买卖、运输、储存毒鼠强等禁用剧毒化学品，具有下列情形之一的，属于刑法", "第一百二十五条", "规定的“情节严重”，处十年以上有期徒刑、无期徒刑或者死刑："], [["（一）非法制造、买卖、运输、储存原粉、原液、制剂500克以上，或者饵料20千克以上的；"], ["（二）在非法制造、买卖、运输、储存过程中致3人以上重伤、死亡，或者造成公私财产损失20万元以上的；"], ["（三）非法制造、买卖、运输、储存原粉、原液、制剂50克以上不满500克，或者饵料2千克以上不满20千克，并具有其他严重情节的。"]]⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["单位非法制造、买卖、运输、储存毒鼠强等禁用剧毒化学品的，依照", "本解释第一条", "、", "第二条", "规定的定罪量刑标准执行。"], []⟩] }

/-- 第4条 -/
def a4 : Article :=
  { num := 4, path := "",
    paras := [
    ⟨["对非法制造、买卖、运输、储存毒鼠强等禁用剧毒化学品行为负有查处职责的国家机关工作人员，滥用职权或者玩忽职守，致使公共财产、国家和人民利益遭受重大损失的，依照刑法", "第三百九十七条", "的规定，以滥用职权罪或者玩忽职守罪追究刑事责任。"], []⟩] }

/-- 第5条 -/
def a5 : Article :=
  { num := 5, path := "",
    paras := [
    ⟨["本解释施行以前，确因生产、生活需要而非法制造、买卖、运输、储存毒鼠强等禁用剧毒化学品饵料自用，没有造成严重社会危害的，可以依照刑法", "第十三条", "的规定，不作为犯罪处理。"], []⟩,
    ⟨["本解释施行以后，确因生产、生活需要而非法制造、买卖、运输、储存毒鼠强等禁用剧毒化学品饵料自用，构成犯罪，但没有造成严重社会危害，经教育确有悔改表现的，可以依法从轻、减轻或者免除处罚。"], []⟩] }

/-- 第6条 -/
def a6 : Article :=
  { num := 6, path := "",
    paras := [
    ⟨["本解释所称“毒鼠强等禁用剧毒化学品”，是指国家明令禁止的毒鼠强、氟乙酰胺、氟乙酸钠、毒鼠硅、甘氟（见附表）。"], []⟩] }

/-- 全部 6 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3, a4, a5, a6]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [2]), (2, [3]), (3, [0]), (4, [0]), (5, [0,0]), (6, [0])]

/-- 骨架。 -/
def skeleton : Skeleton :=
  { entries := entries, books := 0,
    chapters := [] }

/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/
theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel

/-- 条号从第1条到第6条连续，没有缺号、重号，也没有“之几”。 -/
theorem numbering : articles.map Article.id = (List.range' 1 6).map (fun n => (⟨n, 0⟩ : ArtId)) := by decide +kernel

/-- 内部引用（2 处），每一处都指向本文件中真实存在的条、款、项、编、章、节。 -/
def refs : List Ref :=
  [{ fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "本解释第一条", target := .article 1 },
   { fromArticle := 3, fromPara := 1, fromItem := 0, piece := 3, text := "第二条", target := .article 2 }]

/-- 每一处引用都找得到目标。 -/
theorem refs_unresolved : unresolved skeleton refs = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refs_quoted : allQuoted articles refs = true := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["关于办理非法制造、买卖、运输、储存",
   "毒鼠强等禁用剧毒化学品刑事案件",
   "具体应用法律若干问题的解释",
   "法释〔2003〕14号",
   "（2003年8月29日最高人民法院审判委员会第1287次会议、2003年2月13日最高人民检察院第九届检察委员会第119次会议通过　2003年9月4日最高人民法院、最高人民检察院公告公布　自2003年10月1日起施行）",
   "为依法惩治非法制造、买卖、运输、储存毒鼠强等禁用剧毒化学品的犯罪活动，维护公共安全，根据刑法有关规定，现就办理这类刑事案件具体应用法律的若干问题解释如下："]

/-- 附件。 -/
def appendix : List String :=
  ["附表：",
   "〔表1〕"]

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  [[["序号", "通用名称", "中文名称", "英文名称", "分子式", "CAS号"], ["", "", "化学名", "别名", "化学名（英文）", "别名（英文）", "", ""], ["1", "毒鼠强", "2，6－二硫－1，3，5，7－四氮三环[3，3，1，1，3，7]癸烷－2，2，6，6－四氧化物", "四亚甲基二砜四胺", "2，6－dithia－1，3，5，7－tetra－zatricyclo－[3，3，1，1，3，7]decane－2，2，6，6－tetraoside", "tetramine", "C4H9N4O4S2", "80－12－6"], ["2", "氟乙酰胺", "氟乙酰胺", "敌蚜胺", "Fluoroacetamide", "Fluokil 100", "C2H4FNO", "640－19－7"], ["3", "氟乙酸钠", "氟乙酸钠", "一氟乙酸钠", "Sodium monofluo fluoroacetate", "Compound 1080", "C2H2FNaO2", "62－74－8"], ["4", "毒鼠硅", "1－（对氯苯基）－2，8，9－三氧－5氮－1硅双环（3，3，3）十二烷", "氯硅宁、硅灭鼠", "1－（p－chloropeny1）－2，8，9－trioxo－5－nitrigen－1－silicon－dicyclo－（3，3，3）undencane", "RS－150，\nsilatrane", "C12H6CINO3Si", "29025－67－0"], ["5", "甘氟", "1，3－二氟内醇－2和1－氯－3氟丙醇－2混合物", "伏鼠酸、鼠甘伏", "1，3－difluoirhydrine of glycerin and 2－chloroflurohydrine of glycerin", "Glyfuor\nGliftor", "C3H6F2O，\nC3H6CIFO", ""]]]

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院、最高人民检察院关于办理非法制造、买卖、运输、储存毒鼠强等禁用剧毒化学品刑事案件具体应用法律若干问题的解释", category := "司法解释",
    published := "2003-09-04", effective := "2003-10-01", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb5c4c015ffb805a440348
