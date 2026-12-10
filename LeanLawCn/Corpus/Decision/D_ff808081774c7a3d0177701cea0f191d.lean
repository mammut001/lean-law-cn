-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff808081774c7a3d0177701cea0f191d

/-! # 全国人民代表大会常务委员会关于军官制度改革期间暂时调整适用相关法律规定的决定

有关法律问题和重大问题的决定。全国人民代表大会常务委员会， 公布，2017-01-01 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808081774c7a3d0177701cea0f191d` 的官方 docx，SHA-256 `a6f658e64d62e6b702f9f08b45cba0777dc4ba3c7fb952640e8f02cfaf96ae1e`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["按照党中央批准的深化国防和军队改革总体方案，为加快建立军官职业化制度，构建科学规范的军官制度体系，适应现代军队建设和作战要求，第十二届全国人民代表大会常务委员会第二十五次会议决定：军官制度改革期间，暂时调整适用《中华人民共和国现役军官法》、《中国人民解放军军官军衔条例》中军官职务等级、军衔、职务任免、教育培训、待遇保障、退役安置有关规定。具体办法和试行范围，由中央军事委员会组织制定和予以明确。改革措施成熟后，及时修改完善有关法律。",
   "本决定自2017年1月1日起施行。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于军官制度改革期间暂时调整适用相关法律规定的决定", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "2017-01-01", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff808081774c7a3d0177701cea0f191d
