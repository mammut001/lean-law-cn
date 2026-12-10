-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff808081774c72b30177711d29c21e27

/-! # 全国人民代表大会常务委员会关于中国人民解放军保卫部门对军队内部发生的刑事案件行使公安机关的侦查、拘留、预审和执行逮捕的职权的决定

有关法律问题和重大问题的决定。全国人民代表大会常务委员会， 公布，1993-12-29 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808081774c72b30177711d29c21e27` 的官方 docx，SHA-256 `4f6719b48d7c33bd4150397c9d805ba290cfe0058a94bc8c2439d66c1b8784b0`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["中国人民解放军保卫部门承担军队内部发生的刑事案件的侦查工作，同公安机关对刑事案件的侦查工作性质是相同的，因此，军队保卫部门对军队内部发生的刑事案件，可以行使宪法和法律规定的公安机关的侦查、拘留、预审和执行逮捕的职权。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于中国人民解放军保卫部门对军队内部发生的刑事案件行使公安机关的侦查、拘留、预审和执行逮捕的职权的决定", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "1993-12-29", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff808081774c72b30177711d29c21e27
