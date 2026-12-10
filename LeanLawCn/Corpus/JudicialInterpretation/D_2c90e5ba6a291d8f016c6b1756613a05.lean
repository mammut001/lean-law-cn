-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_2c90e5ba6a291d8f016c6b1756613a05

/-! # 最高人民法院关于办理减刑、假释案件具体应用法律的补充规定

司法解释。最高人民法院，2019-04-24 公布，2019-06-01 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `2c90e5ba6a291d8f016c6b1756613a05` 的官方 docx，SHA-256 `daa502b93dbd47d80277b95831f0b9d504ae2128896d8384e42f18557622e336`。

内部引用一共 2 处，按能否找到目标分成 `refs`（2 处）和 `faults`（0 处）两组，各有定理；生成器不丢掉任何一处。 -/

/-- 第1条 -/
def a1 : Article :=
  { num := 1, path := "",
    paras := [
    ⟨["对拒不认罪悔罪的，或者确有履行能力而不履行或者不全部履行生效裁判中财产性判项的，不予假释，一般不予减刑。"], []⟩] }

/-- 第2条 -/
def a2 : Article :=
  { num := 2, path := "",
    paras := [
    ⟨["被判处十年以上有期徒刑，符合减刑条件的，执行三年以上方可减刑；被判处不满十年有期徒刑，符合减刑条件的，执行二年以上方可减刑。"], []⟩,
    ⟨["确有悔改表现或者有立功表现的，一次减刑不超过六个月有期徒刑；确有悔改表现并有立功表现的，一次减刑不超过九个月有期徒刑；有重大立功表现的，一次减刑不超过一年有期徒刑。"], []⟩,
    ⟨["被判处十年以上有期徒刑的，两次减刑之间应当间隔二年以上；被判处不满十年有期徒刑的，两次减刑之间应当间隔一年六个月以上。"], []⟩] }

/-- 第3条 -/
def a3 : Article :=
  { num := 3, path := "",
    paras := [
    ⟨["被判处无期徒刑，符合减刑条件的，执行四年以上方可减刑。"], []⟩,
    ⟨["确有悔改表现或者有立功表现的，可以减为二十三年有期徒刑；确有悔改表现并有立功表现的，可以减为二十二年以上二十三年以下有期徒刑；有重大立功表现的，可以减为二十一年以上二十二年以下有期徒刑。"], []⟩,
    ⟨["无期徒刑减为有期徒刑后再减刑时，减刑幅度比照", "本规定第二条", "的规定执行。两次减刑之间应当间隔二年以上。"], []⟩] }

/-- 第4条 -/
def a4 : Article :=
  { num := 4, path := "",
    paras := [
    ⟨["被判处死刑缓期执行的，减为无期徒刑后，符合减刑条件的，执行四年以上方可减刑。"], []⟩,
    ⟨["确有悔改表现或者有立功表现的，可以减为二十五年有期徒刑；确有悔改表现并有立功表现的，可以减为二十四年六个月以上二十五年以下有期徒刑；有重大立功表现的，可以减为二十四年以上二十四年六个月以下有期徒刑。"], []⟩,
    ⟨["减为有期徒刑后再减刑时，减刑幅度比照", "本规定第二条", "的规定执行。两次减刑之间应当间隔二年以上。"], []⟩] }

/-- 第5条 -/
def a5 : Article :=
  { num := 5, path := "",
    paras := [
    ⟨["罪犯有重大立功表现的，减刑时可以不受上述起始时间和间隔时间的限制。"], []⟩] }

/-- 第6条 -/
def a6 : Article :=
  { num := 6, path := "",
    paras := [
    ⟨["对本规定所指贪污贿赂罪犯适用假释时，应当从严掌握。"], []⟩] }

/-- 第7条 -/
def a7 : Article :=
  { num := 7, path := "",
    paras := [
    ⟨["本规定自2019年6月1日起施行。此前发布的司法解释与本规定不一致的，以本规定为准。"], []⟩] }

/-- 全部 7 条，按原文顺序。 -/
def articles : List Article :=
  [a1, a2, a3, a4, a5, a6, a7]

/-- 各条的编号和形状（每一款下的项数）。 -/
def entries : List (ArtId × Shape) :=
  [(1, [0]), (2, [0,0,0]), (3, [0,0,0]), (4, [0,0,0]), (5, [0]), (6, [0]), (7, [0])]

/-- 骨架。 -/
def skeleton : Skeleton :=
  { entries := entries, books := 0,
    chapters := [] }

/-- 骨架就是从全文数出来的：每一条的编号和形状都与全文一致。 -/
theorem skeleton_from_text : articles.map (fun a => (a.id, a.shape)) = entries := by decide +kernel

/-- 条号从第1条到第7条连续，没有缺号、重号，也没有“之几”。 -/
theorem numbering : articles.map Article.id = (List.range' 1 7).map (fun n => (⟨n, 0⟩ : ArtId)) := by decide +kernel

/-- 内部引用（2 处），每一处都指向本文件中真实存在的条、款、项、编、章、节。 -/
def refs : List Ref :=
  [{ fromArticle := 3, fromPara := 3, fromItem := 0, piece := 1, text := "本规定第二条", target := .article 2 },
   { fromArticle := 4, fromPara := 3, fromItem := 0, piece := 1, text := "本规定第二条", target := .article 2 }]

/-- 每一处引用都找得到目标。 -/
theorem refs_unresolved : unresolved skeleton refs = [] := by decide +kernel

/-- 每一处引用文字，都是出处那一款（或项）原文中的一片。 -/
theorem refs_quoted : allQuoted articles refs = true := by decide +kernel

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔2019〕6号",
   "（2019年3月25日最高人民法院审判委员会第1763次会议通过，自2019年6月1日起施行）",
   "为准确把握宽严相济刑事政策，严格执行《最高人民法院关于办理减刑、假释案件具体应用法律的规定》，现对《中华人民共和国刑法修正案（九）》施行后，依照刑法分则第八章贪污贿赂罪判处刑罚的原具有国家工作人员身份的罪犯的减刑、假释补充规定如下："]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于办理减刑、假释案件具体应用法律的补充规定", category := "司法解释",
    published := "2019-04-24", effective := "2019-06-01", status := "有效",
    preamble := preamble, articles := articles, appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_2c90e5ba6a291d8f016c6b1756613a05
