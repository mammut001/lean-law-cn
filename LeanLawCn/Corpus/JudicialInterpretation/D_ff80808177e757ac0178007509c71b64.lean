-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e757ac0178007509c71b64

/-! # 最高人民法院关于新民间借贷司法解释适用范围问题的批复

司法解释。最高人民法院，2020-12-29 公布，2021-01-01 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff80808177e757ac0178007509c71b64` 的官方 docx，SHA-256 `cff11d7b852ff28119036f5f6ba3f9e0fa2bbb2d377a0a7bc5fed56a9713038a`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔2020〕27号",
   "（2020年11月9日最高人民法院审判委员会",
   "第1815次会议通过，自2021年1月1日起施行）",
   "广东省高级人民法院：",
   "你院《关于新民间借贷司法解释有关法律适用问题的请示》（粤高法〔2020〕108号）收悉。经研究，批复如下：",
   "一、关于适用范围问题。经征求金融监管部门意见，由地方金融监管部门监管的小额贷款公司、融资担保公司、区域性股权市场、典当行、融资租赁公司、商业保理公司、地方资产管理公司等七类地方金融组织，属于经金融监管部门批准设立的金融机构，其因从事相关金融业务引发的纠纷，不适用新民间借贷司法解释。",
   "二、其它两问题已在修订后的司法解释中予以明确，请遵照执行。",
   "三、本批复自2021年1月1日起施行。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于新民间借贷司法解释适用范围问题的批复", category := "司法解释",
    published := "2020-12-29", effective := "2021-01-01", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e757ac0178007509c71b64
