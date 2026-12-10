-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff808081777d07c50177804bcf5c0413

/-! # 全国人民代表大会关于批准澳门特别行政区基本法起草委员会关于设立全国人民代表大会常务委员会澳门特别行政区基本法委员会的建议的决定

有关法律问题和重大问题的决定。全国人民代表大会， 公布，1993-03-31 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808081777d07c50177804bcf5c0413` 的官方 docx，SHA-256 `d6cb22b99037587ee454bef7ca7464002e3e43fdb9cc757b52017be836bcae31`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第八届全国人民代表大会第一次会议决定：",
   "一、批准澳门特别行政区基本法起草委员会关于设立全国人民代表大会常务委员会澳门特别行政区基本法委员会的建议。",
   "二、在《中华人民共和国澳门特别行政区基本法》实施时，设立全国人民代表大会常务委员会澳门特别行政区基本法委员会。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会关于批准澳门特别行政区基本法起草委员会关于设立全国人民代表大会常务委员会澳门特别行政区基本法委员会的建议的决定", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "1993-03-31", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff808081777d07c50177804bcf5c0413
