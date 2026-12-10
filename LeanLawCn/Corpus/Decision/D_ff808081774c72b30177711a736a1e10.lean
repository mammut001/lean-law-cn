-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff808081774c72b30177711a736a1e10

/-! # 全国人民代表大会常务委员会关于《中华人民共和国澳门特别行政区基本法》葡萄牙文本的决定

有关法律问题和重大问题的决定。全国人民代表大会常务委员会， 公布，1993-07-02 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808081774c72b30177711a736a1e10` 的官方 docx，SHA-256 `233cc57d9cfc0f4dcdca0df15edd1d703271d07b12d6495a22b3d0d1d7e8cf1e`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第八届全国人民代表大会常务委员会第二次会议决定：全国人民代表大会法律委员会主持审定的《中华人民共和国澳门特别行政区基本法》葡萄牙文译本为正式葡文本，和中文本同样使用；葡文本中的用语的含义如果有与中文本有出入的，以中文本为准。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于《中华人民共和国澳门特别行政区基本法》葡萄牙文本的决定", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "1993-07-02", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff808081774c72b30177711a736a1e10
