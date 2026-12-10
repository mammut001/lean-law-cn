-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4130e3f91bfc

/-! # 中华人民共和国房产税暂行条例

行政法规。国务院，2011-01-08 公布，数据库未标注施行日期；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff8080816f3cbb3c016f4130e3f91bfc` 的官方 docx，SHA-256 `570c77ea8d959bc8f1a74c8cd9b7b641d5f99cf5285c1b86ee41df9611f1304d`。

内部引用一共 2 处，按能否找到目标分成 `refs`（2 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["房产税在城市、县城、建制镇和工矿区征收。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["房产税由产权所有人缴纳。产权属于全民所有的，由经营管理的单位缴纳。产权出典的，由承典人缴纳。产权所有人、承典人不在房产所在地的，或者产权未确定及租典纠纷未解决的，由房产代管人或者使用人缴纳。"], []⟩,
    ⟨["前款", "列举的产权所有人、经营管理单位、承典人、房产代管人或者使用人，统称为纳税义务人(以下简称纳税人)。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["房产税依照房产原值一次减除10%至30%后的余值计算缴纳。具体减除幅度，由省、自治区、直辖市人民政府规定。"], []⟩,
    ⟨["没有房产原值作为依据的，由房产所在地税务机关参考同类房产核定。"], []⟩,
    ⟨["房产出租的，以房产租金收入为房产税的计税依据。"], []⟩] }

/-- 第4条 -/
def a4 : Article :=
  { num := 4, path := "",
    paras := [
    ⟨["房产税的税率，依照房产余值计算缴纳的，税率为1.2%；依照房产租金收入计算缴纳的，税率为12%。"], []⟩] }

/-- 第5条 -/
def a5 : Article :=
  { num := 5, path := "",
    paras := [
    ⟨["下列房产免纳房产税："], []⟩,
    ⟨["一、国家机关、人民团体、军队自用的房产；"], []⟩,
    ⟨["二、由国家财政部门拨付事业经费的单位自用的房产；"], []⟩,
    ⟨["三、宗教寺庙、公园、名胜古迹自用的房产；"], []⟩,
    ⟨["四、个人所有非营业用的房产；"], []⟩,
    ⟨["五、经财政部批准免税的其他房产。"], []⟩] }

/-- 第6条 -/
def a6 : Article :=
  { num := 6, path := "",
    paras := [
    ⟨["除", "本条例第五条", "规定者外，纳税人纳税确有困难的，可由省、自治区、直辖市人民政府确定，定期减征或者免征房产税。"], []⟩] }

/-- 第7条 -/
def a7 : Article :=
  { num := 7, path := "",
    paras := [
    ⟨["房产税按年征收、分期缴纳。纳税期限由省、自治区、直辖市人民政府规定。"], []⟩] }

/-- 第8条 -/
def a8 : Article :=
  { num := 8, path := "",
    paras := [
    ⟨["房产税的征收管理，依照《中华人民共和国税收征收管理法》的规定办理。"], []⟩] }

/-- 第9条 -/
def a9 : Article :=
  { num := 9, path := "",
    paras := [
    ⟨["房产税由房产所在地的税务机关征收。"], []⟩] }

/-- 第10条 -/
def a10 : Article :=
  { num := 10, path := "",
    paras := [
    ⟨["本条例由财政部负责解释；施行细则由省、自治区、直辖市人民政府制定，抄送财政部备案。"], []⟩] }

/-- 第11条 -/
def a11 : Article :=
  { num := 11, path := "",
    paras := [
    ⟨["本条例自1986年10月1日起施行。"], []⟩] }

/-- 全部 11 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [0]), (2, [0,0]), (3, [0,0,0]), (4, [0]), (5, [0,0,0,0,0,0]), (6, [0]), (7, [0]), (8, [0]), (9, [0]), (10, [0]), (11, [0])]

/-- 骨架。 -/
def skeleton : Skeleton :=
  { entries := entries, books := 0,
    chapters := [] }

/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/
theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel

/-- 条号从第1条到第11条连续，没有缺号、重号，也没有“之几”。 -/
theorem numbering : articles.map Article.id = (List.range' 1 11).map (fun n => (⟨n, 0⟩ : ArtId)) := by decide +kernel

/-- 内部引用（2 处），每一处都指向本文件中真实存在的条、款、项、编、章、节。 -/
def refs : List Ref :=
  [{ fromArticle := 2, fromPara := 2, fromItem := 0, piece := 0, text := "前款", target := .para 2 1 },
   { fromArticle := 6, fromPara := 1, fromItem := 0, piece := 1, text := "本条例第五条", target := .article 5 }]

/-- 每一处引用都找得到目标。 -/
theorem refs_unresolved : unresolved skeleton refs = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refs_quoted : allQuoted articles refs = true := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["(1986年9月15日国务院发布　根据2011年1月8日《国务院关于废止和修改部分行政法规的决定》修订)"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "中华人民共和国房产税暂行条例", category := "行政法规",
    published := "2011-01-08", effective := "", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3cbb3c016f4130e3f91bfc
