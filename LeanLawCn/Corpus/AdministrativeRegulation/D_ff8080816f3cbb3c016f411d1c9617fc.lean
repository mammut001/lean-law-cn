-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f411d1c9617fc

/-! # 中华人民共和国港口间海上旅客运输赔偿责任限额规定

行政法规。国务院，1993-12-17 公布，数据库未标注施行日期；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff8080816f3cbb3c016f411d1c9617fc` 的官方 docx，SHA-256 `98b1ebfa9bc459fa34198c073e55243db620861b23a4d9730624ec45ed2c6b65`。

内部引用一共 3 处，按能否找到目标分成 `refs`（3 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["根据", "《中华人民共和国海商法》第一百一十七条", "、", "第二百一十一条", "的规定，制定本规定。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["本规定适用于中华人民共和国港口之间海上旅客运输。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["承运人在每次海上旅客运输中的赔偿责任限额，按照下列规定执行："], [["(一)旅客人身伤亡的，每名旅客不超过4万元人民币；"], ["(二)旅客自带行李灭失或者损坏的，每名旅客不超过800元人民币；"], ["(三)旅客车辆包括该车辆所载行李灭失或者损坏的，每一车辆不超过3200元人民币；"], ["(四)", "本款第(二)项、第(三)项", "以外的旅客其他行李灭失或者损坏的，每千克不超过20元人民币。"]]⟩,
    ⟨["承运人和旅客可以书面约定高于", "本条第一款", "规定的赔偿责任限额。"], []⟩] }

/-- 第4条 -/
def a4 : Article :=
  { num := 4, path := "",
    paras := [
    ⟨["海上旅客运输的旅客人身伤亡赔偿责任限制，按照4万元人民币乘以船舶证书规定的载客定额计算赔偿限额，但是最高不超过2100万元人民币。"], []⟩] }

/-- 第5条 -/
def a5 : Article :=
  { num := 5, path := "",
    paras := [
    ⟨["向外籍旅客、华侨和港、澳、台胞旅客给付的赔偿金，可以兑换成该外国或者地区的货币。其汇率按照赔偿金给付之日中华人民共和国外汇管理部门公布的外汇牌价确定。"], []⟩] }

/-- 第6条 -/
def a6 : Article :=
  { num := 6, path := "",
    paras := [
    ⟨["本规定由中华人民共和国交通部负责解释。"], []⟩] }

/-- 第7条 -/
def a7 : Article :=
  { num := 7, path := "",
    paras := [
    ⟨["本规定自一九九四年一月一日起施行。"], []⟩] }

/-- 全部 7 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3, a4, a5, a6, a7]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [0]), (2, [0]), (3, [4,0]), (4, [0]), (5, [0]), (6, [0]), (7, [0])]

/-- 骨架。 -/
def skeleton : Skeleton :=
  { entries := entries, books := 0,
    chapters := [] }

/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/
theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel

/-- 条号从第1条到第7条连续，没有缺号、重号，也没有“之几”。 -/
theorem numbering : articles.map Article.id = (List.range' 1 7).map (fun n => (⟨n, 0⟩ : ArtId)) := by decide +kernel

/-- 内部引用（3 处），每一处都指向本文件中真实存在的条、款、项、编、章、节。 -/
def refs : List Ref :=
  [{ fromArticle := 3, fromPara := 1, fromItem := 4, piece := 1, text := "本款第(二)项、第(三)项", target := .item 3 1 2 },
   { fromArticle := 3, fromPara := 1, fromItem := 4, piece := 1, text := "本款第(二)项、第(三)项", target := .item 3 1 3 },
   { fromArticle := 3, fromPara := 2, fromItem := 0, piece := 1, text := "本条第一款", target := .para 3 1 }]

/-- 每一处引用都找得到目标。 -/
theorem refs_unresolved : unresolved skeleton refs = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refs_quoted : allQuoted articles refs = true := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["(1993年11月20日国务院批准　1993年12月17日交通部令第6号发布　自1994年1月1日起施行)"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "中华人民共和国港口间海上旅客运输赔偿责任限额规定", category := "行政法规",
    published := "1993-12-17", effective := "", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f411d1c9617fc
