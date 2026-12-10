-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff808081774c72b301777021c51a1a4c

/-! # 全国人民代表大会常务委员会关于批准长江南京港对外国籍船舶开放的决定

有关法律问题和重大问题的决定。全国人民代表大会常务委员会， 公布，1986-01-20 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808081774c72b301777021c51a1a4c` 的官方 docx，SHA-256 `edd9c2c2de2235eb0fcc4c1dc3f3987976be558ad794c0d9f0fbbf3eb5b652b2`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第六届全国人民代表大会常务委员会第十四次会议，审议了国务院、中央军委提出的关于提请批准南京港对外国籍船舶开放的议案，决定批准将长江南京港对外国籍船舶开放。今后南京港至长江口沿岸再有其他港口需对外国籍船舶开放时，授权国务院审批。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于批准长江南京港对外国籍船舶开放的决定", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "1986-01-20", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff808081774c72b301777021c51a1a4c
