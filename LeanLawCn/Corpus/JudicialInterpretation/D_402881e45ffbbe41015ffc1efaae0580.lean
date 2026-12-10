-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc1efaae0580

/-! # 最高人民法院关于对地下热水的属性及适用法律问题的答复

司法解释。最高人民法院，1996-05-06 公布，1996-05-06 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffbbe41015ffc1efaae0580` 的官方 docx，SHA-256 `68f3abad5359bec9b3d0a9b4de7c7b0c4ef2ec1fc2e3b674150000ed4c5120ad`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["1996年5月6日      〔1996〕法行字第5号",
   "福建省高级人民法院：",
   "你院〔1995〕闽行他字第4号《关于地下热水的属性及适用法律问题的请示》收悉。经研究并征求国务院法制局的意见，现答复如下：",
   "地下热水（25℃以上）属于地热资源，具有矿产资源和水资源的双重属性。对地下热水的勘查、开发、利用、保护和管理应当适用《中华人民共和国矿产资源法》、《中华人民共和国矿产资源法实施细则》和《矿产资源补偿费征收管理规定》。但在依法办理城市规划区内地下热水（25℃以上）的开采登记手续时，应当附具水行政主管部门和城市建设行政主管部门的审查意见。",
   "此复。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于对地下热水的属性及适用法律问题的答复", category := "司法解释",
    published := "1996-05-06", effective := "1996-05-06", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc1efaae0580
