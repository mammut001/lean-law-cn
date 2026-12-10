-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb5c4c015ffb929f8904bb

/-! # 最高人民法院、最高人民检察院关于办理抢夺刑事案件适用法律若干问题的解释

司法解释。最高人民法院、最高人民检察院，2013-11-11 公布，2013-11-18 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffb5c4c015ffb929f8904bb` 的官方 docx，SHA-256 `06e311c33fc5a52c30587f75a3c1b5983e8c08b5e667034de071ffc4acb29d5b`。

内部引用一共 20 处，按能否找到目标分成 `refs`（20 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["抢夺公私财物价值一千元至三千元以上、三万元至八万元以上、二十万元至四十万元以上的，应当分别认定为刑法", "第二百六十七条", "规定的“数额较大”“数额巨大”“数额特别巨大”。"], []⟩,
    ⟨["各省、自治区、直辖市高级人民法院、人民检察院可以根据本地区经济发展状况，并考虑社会治安状况，在", "前款", "规定的数额幅度内，确定本地区执行的具体数额标准，报最高人民法院、最高人民检察院批准。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["抢夺公私财物，具有下列情形之一的，“数额较大”的标准按照", "前条", "规定标准的百分之五十确定："], [["（一）曾因抢劫、抢夺或者聚众哄抢受过刑事处罚的；"], ["（二）一年内曾因抢夺或者哄抢受过行政处罚的；"], ["（三）一年内抢夺三次以上的；"], ["（四）驾驶机动车、非机动车抢夺的；"], ["（五）组织、控制未成年人抢夺的；"], ["（六）抢夺老年人、未成年人、孕妇、携带婴幼儿的人、残疾人、丧失劳动能力人的财物的；"], ["（七）在医院抢夺病人或者其亲友财物的；"], ["（八）抢夺救灾、抢险、防汛、优抚、扶贫、移民、救济款物的；"], ["（九）自然灾害、事故灾害、社会安全事件等突发事件期间，在事件发生地抢夺的；"], ["（十）导致他人轻伤或者精神失常等严重后果的。"]]⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["抢夺公私财物，具有下列情形之一的，应当认定为刑法", "第二百六十七条", "规定的“其他严重情节”："], [["（一）导致他人重伤的；"], ["（二）导致他人自杀的；"], ["（三）具有", "本解释第二条第三项至第十项", "规定的情形之一，数额达到", "本解释第一条", "规定的“数额巨大”百分之五十的。"]]⟩] }

/-- 第4条 -/
def a4 : Article :=
  { num := 4, path := "",
    paras := [
    ⟨["抢夺公私财物，具有下列情形之一的，应当认定为刑法", "第二百六十七条", "规定的“其他特别严重情节”："], [["（一）导致他人死亡的；"], ["（二）具有", "本解释第二条第三项至第十项", "规定的情形之一，数额达到", "本解释第一条", "规定的“数额特别巨大”百分之五十的。"]]⟩] }

/-- 第5条 -/
def a5 : Article :=
  { num := 5, path := "",
    paras := [
    ⟨["抢夺公私财物数额较大，但未造成他人轻伤以上伤害，行为人系初犯，认罪、悔罪，退赃、退赔，且具有下列情形之一的，可以认定为犯罪情节轻微，不起诉或者免予刑事处罚；必要时，由有关部门依法予以行政处罚："], [["（一）具有法定从宽处罚情节的；"], ["（二）没有参与分赃或者获赃较少，且不是主犯的；"], ["（三）被害人谅解的；"], ["（四）其他情节轻微、危害不大的。"]]⟩] }

/-- 第6条 -/
def a6 : Article :=
  { num := 6, path := "",
    paras := [
    ⟨["驾驶机动车、非机动车夺取他人财物，具有下列情形之一的，应当以抢劫罪定罪处罚："], [["（一）夺取他人财物时因被害人不放手而强行夺取的；"], ["（二）驾驶车辆逼挤、撞击或者强行逼倒他人夺取财物的；"], ["（三）明知会致人伤亡仍然强行夺取并放任造成财物持有人轻伤以上后果的。"]]⟩] }

/-- 第7条 -/
def a7 : Article :=
  { num := 7, path := "",
    paras := [
    ⟨["本解释公布施行后，《最高人民法院关于审理抢夺刑事案件具体应用法律若干问题的解释》（法释〔2002〕18号）同时废止；之前发布的司法解释和规范性文件与本解释不一致的，以本解释为准。"], []⟩] }

/-- 全部 7 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3, a4, a5, a6, a7]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [0,0]), (2, [10]), (3, [3]), (4, [2]), (5, [4]), (6, [3]), (7, [0])]

/-- 骨架。 -/
def skeleton : Skeleton :=
  { entries := entries, books := 0,
    chapters := [] }

/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/
theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel

/-- 条号从第1条到第7条连续，没有缺号、重号，也没有“之几”。 -/
theorem numbering : articles.map Article.id = (List.range' 1 7).map (fun n => (⟨n, 0⟩ : ArtId)) := by decide +kernel

/-- 内部引用（20 处），每一处都指向本文件中真实存在的条、款、项、编、章、节。 -/
def refs : List Ref :=
  [{ fromArticle := 1, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 1 1 },
   { fromArticle := 2, fromPara := 1, fromItem := 0, piece := 1, text := "前条", target := .article 1 },
   { fromArticle := 3, fromPara := 1, fromItem := 3, piece := 1, text := "本解释第二条第三项至第十项", target := .itemOfArticle 2 3 },
   { fromArticle := 3, fromPara := 1, fromItem := 3, piece := 1, text := "本解释第二条第三项至第十项", target := .itemOfArticle 2 4 },
   { fromArticle := 3, fromPara := 1, fromItem := 3, piece := 1, text := "本解释第二条第三项至第十项", target := .itemOfArticle 2 5 },
   { fromArticle := 3, fromPara := 1, fromItem := 3, piece := 1, text := "本解释第二条第三项至第十项", target := .itemOfArticle 2 6 },
   { fromArticle := 3, fromPara := 1, fromItem := 3, piece := 1, text := "本解释第二条第三项至第十项", target := .itemOfArticle 2 7 },
   { fromArticle := 3, fromPara := 1, fromItem := 3, piece := 1, text := "本解释第二条第三项至第十项", target := .itemOfArticle 2 8 },
   { fromArticle := 3, fromPara := 1, fromItem := 3, piece := 1, text := "本解释第二条第三项至第十项", target := .itemOfArticle 2 9 },
   { fromArticle := 3, fromPara := 1, fromItem := 3, piece := 1, text := "本解释第二条第三项至第十项", target := .itemOfArticle 2 10 },
   { fromArticle := 3, fromPara := 1, fromItem := 3, piece := 3, text := "本解释第一条", target := .article 1 },
   { fromArticle := 4, fromPara := 1, fromItem := 2, piece := 1, text := "本解释第二条第三项至第十项", target := .itemOfArticle 2 3 },
   { fromArticle := 4, fromPara := 1, fromItem := 2, piece := 1, text := "本解释第二条第三项至第十项", target := .itemOfArticle 2 4 },
   { fromArticle := 4, fromPara := 1, fromItem := 2, piece := 1, text := "本解释第二条第三项至第十项", target := .itemOfArticle 2 5 },
   { fromArticle := 4, fromPara := 1, fromItem := 2, piece := 1, text := "本解释第二条第三项至第十项", target := .itemOfArticle 2 6 },
   { fromArticle := 4, fromPara := 1, fromItem := 2, piece := 1, text := "本解释第二条第三项至第十项", target := .itemOfArticle 2 7 },
   { fromArticle := 4, fromPara := 1, fromItem := 2, piece := 1, text := "本解释第二条第三项至第十项", target := .itemOfArticle 2 8 },
   { fromArticle := 4, fromPara := 1, fromItem := 2, piece := 1, text := "本解释第二条第三项至第十项", target := .itemOfArticle 2 9 },
   { fromArticle := 4, fromPara := 1, fromItem := 2, piece := 1, text := "本解释第二条第三项至第十项", target := .itemOfArticle 2 10 },
   { fromArticle := 4, fromPara := 1, fromItem := 2, piece := 3, text := "本解释第一条", target := .article 1 }]

/-- 每一处引用都找得到目标。 -/
theorem refs_unresolved : unresolved skeleton refs = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refs_quoted : allQuoted articles refs = true := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["中华人民共和国最高人民检察院",
   "公    告",
   "最高人民法院、最高人民检察院《关于办理抢夺刑事案件适用法律若干问题的解释》已于2013年9月30日由最高人民法院审判委员会第1592次会议、2013年10月22日由最高人民检察院第十二届检察委员会第12次会议通过，现予公布，自2013年11月18日起施行。",
   "2013年11月11日",
   "最高人民法院    最高人民检察院",
   "关于办理抢夺刑事案件适用法律",
   "若干问题的解释",
   "法释〔2013〕25号",
   "（2013年9月30日最高人民法院审判委员会第1592次会议、2013年10月22日最高人民检察院第十二届检察委员会第12次会议通过　2013年11月11日最高人民法院、最高人民检察院公告公布　自2013年11月18日起施行）",
   "为依法惩治抢夺犯罪，保护公私财产，根据《中华人民共和国刑法》的有关规定，现就办理此类刑事案件适用法律的若干问题解释如下："]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院、最高人民检察院关于办理抢夺刑事案件适用法律若干问题的解释", category := "司法解释",
    published := "2013-11-11", effective := "2013-11-18", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb5c4c015ffb929f8904bb
