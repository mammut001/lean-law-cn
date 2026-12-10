-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff8081817cac46cf017cac746d4b03d5

/-! # 全国人民代表大会常务委员会关于深化国防动员体制改革期间暂时调整适用相关法律规定的决定

有关法律问题和重大问题的决定。全国人民代表大会常务委员会，2021-10-23 公布，2021-10-24 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff8081817cac46cf017cac746d4b03d5` 的官方 docx，SHA-256 `f1bc51c1bc13daa2cb78c73219f5616ccf300d0540aae8b9f501a2920a0b928f`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["为了深入贯彻党中央关于深化国防动员体制改革的决策部署，依据宪法和《中华人民共和国国防法》，第十三届全国人民代表大会常务委员会第三十一次会议决定：深化国防动员体制改革期间，暂时调整适用《中华人民共和国国防动员法》、《中华人民共和国人民防空法》、《中华人民共和国国防交通法》、《中华人民共和国国防教育法》中有关国防动员以及人民武装动员、经济动员、人民防空、交通战备、国防教育的领导管理体制、军地职能配置、工作机构设置和国防动员资源指挥运用的规定。具体办法按照党中央的有关决定、国务院和中央军事委员会的有关规定执行。改革措施成熟后，及时修改完善有关法律。",
   "本决定自2021年10月24日起施行。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于深化国防动员体制改革期间暂时调整适用相关法律规定的决定", category := "有关法律问题和重大问题的决定（部分）",
    published := "2021-10-23", effective := "2021-10-24", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff8081817cac46cf017cac746d4b03d5
