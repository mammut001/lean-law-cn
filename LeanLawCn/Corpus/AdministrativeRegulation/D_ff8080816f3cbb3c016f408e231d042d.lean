-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f408e231d042d

/-! # 残疾人专用品免征进口税收暂行规定

行政法规。国务院，1997-04-10 公布，数据库未标注施行日期；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff8080816f3cbb3c016f408e231d042d` 的官方 docx，SHA-256 `361439cb931d2de7074fa68b825f3a2134e93695da8eaadc8ca2124e2c66d84f`。

内部引用一共 3 处，按能否找到目标分成 `refs`（3 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["为了支持残疾人康复工作，有利于残疾人专用品进口，制定本规定。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["进口下列残疾人专用品，免征进口关税和进口环节增值税、消费税："], [["(一)肢残者用的支辅具，假肢及其零部件，假眼，假鼻，内脏托带，矫形器，矫形鞋，非机动助行器，代步工具(不包括汽车、摩托车)，生活自助具，特殊卫生用品；"], ["(二)视力残疾者用的盲杖，导盲镜，助视器，盲人阅读器；"], ["(三)语言、听力残疾者用的语言训练器；"], ["(四)智力残疾者用的行为训练器，生活能力训练用品。"]]⟩,
    ⟨["进口", "前款", "所列残疾人专用品，由纳税人直接在海关办理免税手续。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["有关单位进口的国内不能生产的下列残疾人专用品，按隶属关系经民政部或者中国残疾人联合会批准，并报海关总署审核后，免征进口关税和进口环节增值税、消费税："], [["(一)残疾人康复及专用设备，包括床房监护设备、中心监护设备、生化分析仪和超声诊断仪；"], ["(二)残疾人特殊教育设备和职业教育设备；"], ["(三)残疾人职业能力评估测试设备；"], ["(四)残疾人专用劳动设备和劳动保护设备；"], ["(五)残疾人文体活动专用设备；"], ["(六)假肢专用生产、装配、检测设备，包括假肢专用铣磨机、假肢专用真空成型机、假肢专用平板加热器和假肢综合检测仪；"], ["(七)听力残疾者用的助听器。"]]⟩] }

/-- 第4条 -/
def a4 : Article :=
  { num := 4, path := "",
    paras := [
    ⟨["本规定第三条", "规定的有关单位，是指："], [["(一)民政部直属企事业单位和省、自治区、直辖市民政部门所属福利机构、假肢厂和荣誉军人康复医院(包括各类革命伤残军人休养院、荣军医院和荣军康复医院)；"], ["(二)中国残疾人联合会(中国残疾人福利基金会)直属事业单位和省、自治区、直辖市残疾人联合会(残疾人福利基金会)所属福利机构和康复机构。"]]⟩] }

/-- 第5条 -/
def a5 : Article :=
  { num := 5, path := "",
    paras := [
    ⟨["依据本规定免税进口的残疾人专用品，不得擅自移作他用。"], []⟩,
    ⟨["违反", "前款", "规定，将免税进口的物品擅自移作他用，构成走私罪的，依法追究刑事责任；尚不构成犯罪的，按走私行为或者违反海关监管规定的行为论处。"], []⟩] }

/-- 第6条 -/
def a6 : Article :=
  { num := 6, path := "",
    paras := [
    ⟨["海关总署根据本规定制定实施办法。"], []⟩] }

/-- 第7条 -/
def a7 : Article :=
  { num := 7, path := "",
    paras := [
    ⟨["本规定自发布之日起施行。"], []⟩] }

/-- 全部 7 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3, a4, a5, a6, a7]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [0]), (2, [4,0]), (3, [7]), (4, [2]), (5, [0,0]), (6, [0]), (7, [0])]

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
  [{ fromArticle := 2, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 2 1 },
   { fromArticle := 4, fromPara := 1, fromItem := 0, piece := 0, text := "本规定第三条", target := .article 3 },
   { fromArticle := 5, fromPara := 2, fromItem := 0, piece := 1, text := "前款", target := .para 5 1 }]

/-- 每一处引用都找得到目标。 -/
theorem refs_unresolved : unresolved skeleton refs = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refs_quoted : allQuoted articles refs = true := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["(1997年1月22日国务院批准　1997年4月10日海关总署第61号令发布　自发布之日起施行)"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "残疾人专用品免征进口税收暂行规定", category := "行政法规",
    published := "1997-04-10", effective := "", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f408e231d042d
