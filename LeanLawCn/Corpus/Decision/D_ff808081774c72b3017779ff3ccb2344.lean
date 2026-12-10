-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff808081774c72b3017779ff3ccb2344

/-! # 全国人民代表大会常务委员会关于中华人民共和国建国以来制定的法律、法令效力问题的决议

有关法律问题和重大问题的决定。全国人民代表大会常务委员会， 公布，1979-11-29 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808081774c72b3017779ff3ccb2344` 的官方 docx，SHA-256 `09305639eb036912d4fe18edceaa05914ecc258d2f3d455c7350585b6a9abb26`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["为了加强和健全社会主义法制，保障社会主义现代化建设的顺利进行，根据一九五四年第一届全国人民代表大会第一次会议关于中华人民共和国现行法律、法令继续有效的决议的精神，现决定：从一九四九年十月一日中华人民共和国建立以来，前中央人民政府制定、批准的法律、法令；从一九五四年九月二十日第一届全国人民代表大会第一次会议制定中华人民共和国宪法以来，全国人民代表大会和全国人民代表大会常务委员会制定、批准的法律、法令，除了同第五届全国人民代表大会制定的宪法、法律和第五届全国人民代表大会常务委员会制定、批准的法令相抵触的以外，继续有效。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于中华人民共和国建国以来制定的法律、法令效力问题的决议", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "1979-11-29", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff808081774c72b3017779ff3ccb2344
