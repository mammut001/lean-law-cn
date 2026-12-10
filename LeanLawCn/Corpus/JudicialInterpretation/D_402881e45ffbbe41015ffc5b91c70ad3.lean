-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc5b91c70ad3

/-! # 最高人民法院关于适用《行政复议法》第三十条第一款有关问题的批复

司法解释。最高人民法院，2003-02-25 公布，2003-02-28 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffbbe41015ffc5b91c70ad3` 的官方 docx，SHA-256 `f793c0fcca808dc101d50e397e49bad29ac2004cd3f059711d747f9930377b43`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["法释〔2003〕5号",
   "（2003年1月9日最高人民法院审判委员会第1263次会议通过　2003年2月25日最高人民法院公告公布　自2003年2月28日起施行）",
   "山西省高级人民法院：",
   "你院《关于适用〈行政复议法〉第三十条第一款有关问题的请示》收悉。经研究，答复如下：",
   "根据《行政复议法》第三十条第一款的规定，公民、法人或者其他组织认为行政机关确认土地、矿藏、水流、森林、山岭、草原、荒地、滩涂、海域等自然资源的所有权或者使用权的具体行政行为，侵犯其已经依法取得的自然资源所有权或者使用权的，经行政复议后，才可以向人民法院提起行政诉讼，但法律另有规定的除外；对涉及自然资源所有权或者使用权的行政处罚、行政强制措施等其他具体行政行为提起行政诉讼的，不适用《行政复议法》第三十条第一款的规定。",
   "此复。"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院关于适用《行政复议法》第三十条第一款有关问题的批复", category := "司法解释",
    published := "2003-02-25", effective := "2003-02-28", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc5b91c70ad3
