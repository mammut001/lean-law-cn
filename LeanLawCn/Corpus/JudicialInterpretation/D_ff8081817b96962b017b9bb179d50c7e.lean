-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96962b017b9bb179d50c7e

/-! # 最高人民法院关于知识产权侵权诉讼中被告以原告滥用权利为由请求赔偿合理开支问题的批复

司法解释。最高人民法院，2021-06-03 公布，2021-06-03 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff8081817b96962b017b9bb179d50c7e` 的官方 docx，SHA-256 `a091c9a425cda6e8123c70716f0c8bd8692c0867857dd5168588c2369f595958`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔2021〕11号",
   "（2021年5月31日最高人民法院审判委员会第1840次会议通过，自2021年6月3日起施行）",
   "上海市高级人民法院：",
   "你院《关于知识产权侵权诉讼中被告以原告滥用权利为由请求赔偿合理开支问题的请示》（沪高法〔2021〕215号）收悉。经研究，批复如下：",
   "在知识产权侵权诉讼中，被告提交证据证明原告的起诉构成法律规定的滥用权利损害其合法权益,依法请求原告赔偿其因该诉讼所支付的合理的律师费、交通费、食宿费等开支的，人民法院依法予以支持。被告也可以另行起诉请求原告赔偿上述合理开支。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于知识产权侵权诉讼中被告以原告滥用权利为由请求赔偿合理开支问题的批复", category := "司法解释",
    published := "2021-06-03", effective := "2021-06-03", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96962b017b9bb179d50c7e
