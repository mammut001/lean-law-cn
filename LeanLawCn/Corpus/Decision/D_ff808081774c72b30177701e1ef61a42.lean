-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff808081774c72b30177701e1ef61a42

/-! # 全国人民代表大会常务委员会关于批准武汉、九江、芜湖港对外国籍船舶开放的决定

有关法律问题和重大问题的决定。全国人民代表大会常务委员会， 公布，1991-10-30 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808081774c72b30177701e1ef61a42` 的官方 docx，SHA-256 `29c08391475cbe44c9b987a42719635edd0b444d98019de8d0fc1194efe3b6c0`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第七届全国人民代表大会常务委员会第二十二次会议，审议了国务院、中央军委提出的关于提请批准武汉、九江、芜湖港对外国籍船舶开放的议案，决定批准将武汉、九江、芜湖港对外国籍船舶开放。今后，我国再有其他内河港口需对外国籍船舶开放时，授权国务院审批。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于批准武汉、九江、芜湖港对外国籍船舶开放的决定", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "1991-10-30", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff808081774c72b30177701e1ef61a42
