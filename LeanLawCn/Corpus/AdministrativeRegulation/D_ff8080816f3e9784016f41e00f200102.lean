-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e9784016f41e00f200102

/-! # 查检邮件中夹带外币或外币票据暂行处理办法

行政法规。国务院，1950-09-01 公布，数据库未标注施行日期；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff8080816f3e9784016f41e00f200102` 的官方 docx，SHA-256 `cf7e1d52fbad24391d93b5bdb394c4ad31fbd564eaaa21826c0fba479e2dc4e3`。

内部引用一共 4 处，按能否找到目标分成 `refs`（4 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["为严格执行外汇管理，防止利用国内或国际邮件夹带外币或外币票据互相转让流通及私营外汇等情事，特制定本办法。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["本办法所称外币指一切外国币券，所称外币票据系指各种以外币支付之汇票、支票、旅行支票、期票及其他付款凭证等。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["本办法所指邮件之查检工作，应由各地海关或公安机关执行之；其查获外币及外币票据之存兑事宜，由中国人民银行总行授权各地中国银行办理之，无中国银行机构设立之地区则由人民银行办理之。"], []⟩] }

/-- 第4条 -/
def a4 : Article :=
  { num := 4, path := "",
    paras := [
    ⟨["在本国境内互寄或寄往国外之邮件中，如夹带外币一经查获，应报由司法机关一律全部没收之。"], []⟩] }

/-- 第5条 -/
def a5 : Article :=
  { num := 5, path := "",
    paras := [
    ⟨["在本国境内互寄或寄往国外之邮件中，如夹带外币票据一经查获，应由主管检查机关视其情节轻重，报由司法机关令其存兑，处以罚金或予以没收。"], []⟩] }

/-- 第6条 -/
def a6 : Article :=
  { num := 6, path := "",
    paras := [
    ⟨["由国外寄至国内邮件中，如夹带外币或外币票据，一经发现，可由各该邮局暂时代为保管，俟与收件人联系后，持向中国银行换取外汇存单或按牌价兑换人民币，予以发还。"], []⟩] }

/-- 第7条 -/
def a7 : Article :=
  { num := 7, path := "",
    paras := [
    ⟨["经主管检查机关查获应予没收之外币或外币票据，应交由各相关邮局，随时解送所在地之中国银行或人民银行，按牌价折合人民币，由中行或人行签发国库局抬头支票，由各该邮局送交当地国库换取收据，再由邮局将收据备函寄交寄件人(无中行或人行设立之地区，可由各相关邮局解送附近设有中行或人行地区之邮局代办解库手续，俟取得国库收据后，仍交由各相关邮局处理之)。"], []⟩] }

/-- 第8条 -/
def a8 : Article :=
  { num := 8, path := "",
    paras := [
    ⟨["所有经主管检查机关查获应予没收外币或外币票据之相关邮件，应由各该邮局于邮件内加盖“内装已被主管机关查扣”戳记后，随时封发或投递，不得稽延积压，并由各该邮局通知寄件人。"], []⟩] }

/-- 第9条 -/
def a9 : Article :=
  { num := 9, path := "",
    paras := [
    ⟨["凡中国银行或国内经人民银行指定经营外汇业务之银行，基于正当外汇业务所开国外付款之票据，或国外银行所开国内中国银行及指定银行之票据，可不受", "本办法第五条", "及", "第六条", "条文之限制。"], []⟩] }

/-- 第10条 -/
def a10 : Article :=
  { num := 10, path := "",
    paras := [
    ⟨["凡查获应予没收之外币票据属于抬头人性质者，应由主管检查机关移送司法机关，勒令寄件人签妥空白背书或重开支票之手续。"], []⟩] }

/-- 第11条 -/
def a11 : Article :=
  { num := 11, path := "",
    paras := [
    ⟨["凡无中国银行或人民银行机构设立之边远或乡村地区，其持有外币或外币票据拟寄递至附近地区中国银行或人民银行存兑者，经当地区级以上政府证明后，可不受", "本办法第四条", "及", "第五条", "条文之限制。"], []⟩] }

/-- 第12条 -/
def a12 : Article :=
  { num := 12, path := "",
    paras := [
    ⟨["本办法自发布之日起实行。"], []⟩] }

/-- 全部 12 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [0]), (2, [0]), (3, [0]), (4, [0]), (5, [0]), (6, [0]), (7, [0]), (8, [0]), (9, [0]), (10, [0]), (11, [0]), (12, [0])]

/-- 骨架。 -/
def skeleton : Skeleton :=
  { entries := entries, books := 0,
    chapters := [] }

/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/
theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel

/-- 条号从第1条到第12条连续，没有缺号、重号，也没有“之几”。 -/
theorem numbering : articles.map Article.id = (List.range' 1 12).map (fun n => (⟨n, 0⟩ : ArtId)) := by decide +kernel

/-- 内部引用（4 处），每一处都指向本文件中真实存在的条、款、项、编、章、节。 -/
def refs : List Ref :=
  [{ fromArticle := 9, fromPara := 1, fromItem := 0, piece := 1, text := "本办法第五条", target := .article 5 },
   { fromArticle := 9, fromPara := 1, fromItem := 0, piece := 3, text := "第六条", target := .article 6 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 1, text := "本办法第四条", target := .article 4 },
   { fromArticle := 11, fromPara := 1, fromItem := 0, piece := 3, text := "第五条", target := .article 5 }]

/-- 每一处引用都找得到目标。 -/
theorem refs_unresolved : unresolved skeleton refs = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refs_quoted : allQuoted articles refs = true := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["(政务院批准　1950年9月1日中国人民银行、邮电部发布  自发布之日起施行)"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "查检邮件中夹带外币或外币票据暂行处理办法", category := "行政法规",
    published := "1950-09-01", effective := "", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e9784016f41e00f200102
