-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff80808176f4df37017719dc6f113b58

/-! # 全国人民代表大会常务委员会关于废止有关收容教育法律规定和制度的决定

有关法律问题和重大问题的决定。全国人民代表大会常务委员会，2019-12-28 公布，2019-12-29 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff80808176f4df37017719dc6f113b58` 的官方 docx，SHA-256 `7356771373e77f94cec3d0efca2224ed1cb3fcdac8a77595f3ffbe7b01b3515b`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["常务委员会第十五次会议通过）",
   "第十三届全国人民代表大会常务委员会第十五次会议决定：",
   "一、废止《全国人民代表大会常务委员会关于严禁卖淫嫖娼的决定》第四条第二款、第四款，以及据此实行的收容教育制度。",
   "二、在收容教育制度废止前，依法作出的收容教育决定有效；收容教育制度废止后，对正在被依法执行收容教育的人员，解除收容教育，剩余期限不再执行。",
   "本决定自2019年12月29日起施行。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于废止有关收容教育法律规定和制度的决定", category := "有关法律问题和重大问题的决定（部分）",
    published := "2019-12-28", effective := "2019-12-29", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff80808176f4df37017719dc6f113b58
