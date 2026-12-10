-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e46000e279016001415adb0108

/-! # 最高人民法院关于超过诉讼时效期间借款人在催款通知单上签字或者盖章的法律效力问题的批复

司法解释。最高人民法院，1999-02-11 公布，1999-02-16 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e46000e279016001415adb0108` 的官方 docx，SHA-256 `616965d380539762e43301377b085ecd222b52cb9df8a25505eea7cbd23da4e0`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔1999〕7号",
   "（1999年1月29日最高人民法院审判委员会第1042次会议通过　1999年2月11日最高人民法院公告公布　自1999年2月16日起施行）",
   "河北省高级人民法院：",
   "你院〔1998〕冀经一请字第38号《关于超过诉讼时效期间信用社向借款人发出的“催收到期贷款通知单”是否受法律保护的请示》收悉。经研究，答复如下：",
   "根据《中华人民共和国民法通则》第四条、第九十条规定的精神，对于超过诉讼时效期间，信用社向借款人发出催收到期贷款通知单，债务人在该通知单上签字或者盖章的，应当视为对原债务的重新确认，该债权债务关系应受法律保护。",
   "此复。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于超过诉讼时效期间借款人在催款通知单上签字或者盖章的法律效力问题的批复", category := "司法解释",
    published := "1999-02-11", effective := "1999-02-16", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e46000e279016001415adb0108
