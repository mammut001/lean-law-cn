-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Amendment.D_2c909fdd678bf17901678bf691ac04b5

/-! # 中华人民共和国刑法修正案（十）

修正案。全国人民代表大会常务委员会，2017-11-04 公布，2017-11-04 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `2c909fdd678bf17901678bf691ac04b5` 的官方 docx，SHA-256 `85dc0b906a4ba80376408c629dd9e330cc5d07fe2118857e46ec03d0f64680a2`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["为了惩治侮辱国歌的犯罪行为，切实维护国歌奏唱、使用的严肃性和国家尊严，在刑法第二百九十九条中增加一款作为第二款，将该条修改为:",
   "“在公共场合，故意以焚烧、毁损、涂划、玷污、践踏等方式侮辱中华人民共和国国旗、国徽的，处三年以下有期徒刑、拘役、管制或者剥夺政治权利。",
   "“在公共场合，故意篡改中华人民共和国国歌歌词、曲谱，以歪曲、贬损方式奏唱国歌，或者以其他方式侮辱国歌，情节严重的，依照前款的规定处罚。”",
   "本修正案自公布之日起施行。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "中华人民共和国刑法修正案（十）", category := "修正案",
    published := "2017-11-04", effective := "2017-11-04", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Amendment.D_2c909fdd678bf17901678bf691ac04b5
