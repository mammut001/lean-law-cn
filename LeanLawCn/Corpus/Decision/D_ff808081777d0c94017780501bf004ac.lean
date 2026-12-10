-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff808081777d0c94017780501bf004ac

/-! # 全国人民代表大会关于批准香港特别行政区基本法起草委员会关于设立全国人民代表大会常务委员会香港特别行政区基本法委员会的建议的决定

有关法律问题和重大问题的决定。全国人民代表大会， 公布，1990-04-04 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808081777d0c94017780501bf004ac` 的官方 docx，SHA-256 `ca8c461a76d73bde570d7af13dec8bbc6a1054db1b6a7c7dbfb5f18102253d41`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第七届全国人民代表大会第三次会议决定：",
   "一、批准香港特别行政区基本法起草委员会关于设立全国人民代表大会常务委员会香港特别行政区基本法委员会的建议。",
   "二、在《中华人民共和国香港特别行政区基本法》实施时，设立全国人民代表大会常务委员会香港特别行政区基本法委员会。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会关于批准香港特别行政区基本法起草委员会关于设立全国人民代表大会常务委员会香港特别行政区基本法委员会的建议的决定", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "1990-04-04", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff808081777d0c94017780501bf004ac
