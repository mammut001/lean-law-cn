-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb5c4c015ffb9161a104a0

/-! # 最高人民法院关于对人民法院终结执行行为提出执行异议期限问题的批复

司法解释。最高人民法院，2016-02-14 公布，2016-02-15 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffb5c4c015ffb9161a104a0` 的官方 docx，SHA-256 `e072612034ca8ad2b784e5216d6e8a7fe845e6e099c53aa5031bc32377326289`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔2016〕3号",
   "湖北省高级人民法院：",
   "你院《关于咸宁市广泰置业有限公司与咸宁市枫丹置业有限公司房地产开发经营合同纠纷案的请示》（鄂高法〔2015〕295号）收悉。经研究，批复如下：",
   "当事人、利害关系人依照民事诉讼法第二百二十五条规定对终结执行行为提出异议的，应当自收到终结执行法律文书之日起六十日内提出；未收到法律文书的，应当自知道或者应当知道人民法院终结执行之日起六十日内提出。批复发布前终结执行的，自批复发布之日起六十日内提出。超出该期限提出执行异议的，人民法院不予受理。",
   "此复。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于对人民法院终结执行行为提出执行异议期限问题的批复", category := "司法解释",
    published := "2016-02-14", effective := "2016-02-15", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffb5c4c015ffb9161a104a0
