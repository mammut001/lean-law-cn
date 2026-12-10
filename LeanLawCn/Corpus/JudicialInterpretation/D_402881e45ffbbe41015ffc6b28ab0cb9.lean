-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc6b28ab0cb9

/-! # 最高人民法院关于挪用公款犯罪如何计算追诉期限问题的批复

司法解释。最高人民法院，2003-09-22 公布，2003-10-10 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffbbe41015ffc6b28ab0cb9` 的官方 docx，SHA-256 `55f9eee7d5963bc62ea525f195cf6f208139f071aa797cac4194b54c37651ca0`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔2003〕16号",
   "（2003年9月18日最高人民法院审判委员会第1290次会议通过　2003年9月22日最高人民法院公告公布　自2003年10月10日起施行）",
   "天津市高级人民法院：",
   "你院津高法〔2002〕4号《关于挪用公款犯罪如何计算追诉期限问题的请示》收悉。经研究，答复如下：",
   "根据刑法第八十九条、第三百八十四条的规定，挪用公款归个人使用，进行非法活动的，或者挪用公款数额较大、进行营利活动的，犯罪的追诉期限从挪用行为实施完毕之日起计算；挪用公款数额较大、超过三个月未还的，犯罪的追诉期限从挪用公款罪成立之日起计算。挪用公款行为有连续状态的，犯罪的追诉期限应当从最后一次挪用行为实施完毕之日或者犯罪成立之日起计算。",
   "此复。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于挪用公款犯罪如何计算追诉期限问题的批复", category := "司法解释",
    published := "2003-09-22", effective := "2003-10-10", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc6b28ab0cb9
