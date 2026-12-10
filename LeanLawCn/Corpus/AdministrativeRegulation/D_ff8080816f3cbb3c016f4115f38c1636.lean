-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4115f38c1636

/-! # 关于不满300总吨船舶及沿海运输、沿海作业船舶海事赔偿限额的规定

行政法规。国务院，1993-11-15 公布，数据库未标注施行日期；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff8080816f3cbb3c016f4115f38c1636` 的官方 docx，SHA-256 `37d78212426d0ee7c6299ce4317fe3fa75b15fc0ce14e61467bbeda48754c7fb`。

内部引用一共 3 处，按能否找到目标分成 `refs`（3 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["根据", "《中华人民共和国海商法》第二百一十条", "规定，制定本规定。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["本规定适用于超过20总吨、不满300总吨的船舶及300总吨以上从事中华人民共和国港口之间货物运输或者沿海作业的船舶。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["除", "本规定第四条", "另有规定外，不满300总吨船舶的海事赔偿责任限制，依照下列规定计算赔偿限额："], [["(一)关于人身伤亡的赔偿请求：\n1、超过20总吨、21总吨以下的船舶，赔偿限额为54000计算单位；\n2、超过21总吨的船舶，超过部分每吨增加1000计算单位。"], ["(二)关于非人身伤亡的赔偿请求：\n1、超过20总吨、21总吨以下的船舶，赔偿限额为27500计算单位；\n2、超过21总吨的船舶，超过部分每吨增加500计算单位。"]]⟩] }

/-- 第4条 -/
def a4 : Article :=
  { num := 4, path := "",
    paras := [
    ⟨["从事中华人民共和国港口之间货物运输或者沿海作业的船舶，不满300总吨的，其海事赔偿限额依照", "本规定第三条", "规定的赔偿限额的50%计算；300总吨以上的，其海事赔偿限额依照", "《中华人民共和国海商法》第二百一十条第一款", "规定的赔偿限额的50%计算。"], []⟩] }

/-- 第5条 -/
def a5 : Article :=
  { num := 5, path := "",
    paras := [
    ⟨["同一事故中的当事船舶的海事赔偿限额，有适用", "《中华人民共和国海商法》第二百一十条", "或者", "本规定第三条", "规定的，其他当事船舶的海事赔偿限额应当同样适用。"], []⟩] }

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
  [(1, [0]), (2, [0]), (3, [2]), (4, [0]), (5, [0]), (6, [0]), (7, [0])]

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
  [{ fromArticle := 3, fromPara := 1, fromItem := 0, piece := 1, text := "本规定第四条", target := .article 4 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 1, text := "本规定第三条", target := .article 3 },
   { fromArticle := 5, fromPara := 1, fromItem := 0, piece := 3, text := "本规定第三条", target := .article 3 }]

/-- 每一处引用都找得到目标。 -/
theorem refs_unresolved : unresolved skeleton refs = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refs_quoted : allQuoted articles refs = true := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["(1993年11月7日国务院批准　1993年11月15日交通部令第5号发布　自1994年1月1日起施行)"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "关于不满300总吨船舶及沿海运输、沿海作业船舶海事赔偿限额的规定", category := "行政法规",
    published := "1993-11-15", effective := "", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4115f38c1636
