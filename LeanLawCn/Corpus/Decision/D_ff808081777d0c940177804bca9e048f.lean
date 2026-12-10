-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.Decision.D_ff808081777d0c940177804bca9e048f

/-! # 全国人民代表大会常务委员会关于批准法制工作委员会关于对1978年底以前颁布的法律进行清理的情况和意见的报告的决定

有关法律问题和重大问题的决定。全国人民代表大会常务委员会， 公布，1987-11-24 施行；（数据库不标时效性）。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff808081777d0c940177804bca9e048f` 的官方 docx，SHA-256 `58dd1644ee5905073054dbd4a4b2f7bfa64217101e7aba0c4cf6acd7d12202fb`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第六届全国人民代表大会常务委员会第二十三次会议决定：批准《全国人大常委会法制工作委员会关于对1978年底以前颁布的法律进行清理的情况和意见的报告》以及附件一《1978年底以前颁布的已经失效的法律目录》、附件二《1978年底以前全国人民代表大会常务委员会批准的已经不再适用的民族自治地方的组织条例目录》。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "全国人民代表大会常务委员会关于批准法制工作委员会关于对1978年底以前颁布的法律进行清理的情况和意见的报告的决定", category := "有关法律问题和重大问题的决定（部分）",
    published := "", effective := "1987-11-24", status := "（数据库不标时效性）",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.Decision.D_ff808081777d0c940177804bca9e048f
