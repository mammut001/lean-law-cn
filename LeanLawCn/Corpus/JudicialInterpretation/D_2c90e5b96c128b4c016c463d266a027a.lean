-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_2c90e5b96c128b4c016c463d266a027a

/-! # 最高人民检察院关于认定累犯如何确定刑罚执行完毕以后“五年以内”起始日期的批复

司法解释。最高人民检察院，2018-01-28 公布，2018-12-30 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `2c90e5b96c128b4c016c463d266a027a` 的官方 docx，SHA-256 `041582549043a87f15332743c72cfdd8daa3740da73dcedf95386a51013c78b5`。

全文不分条，放在 `preamble` 里。

原文有 1 个表格，在 `tables` 里；正文里在表格的位置写“〔表N〕”。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第十三届检察委员会第十二次会议通过）",
   "北京市人民检察院：",
   "你院《关于认定累犯如何确定刑罚执行完毕以后五年以内起始日期的请示》收悉。经研究，批复如下：",
   "刑法第六十五条第一款规定的“刑罚执行完毕”，是指刑罚执行到期应予释放之日。认定累犯，确定刑罚执行完毕以后“五年以内”的起始日期，应当从刑满释放之日起计算。",
   "此复。",
   "最 高 人 民 检 察 院",
   "2018年12月28日",
   "（此件发至县级人民检察院）",
   "〔表1〕"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  [[["抄送：全国人大常委会法工委、高法院、公安部、司法部；\n各省、自治区、直辖市人民检察院，军事检察院，\n新疆生产建设兵团人民检察院；\n本院领导同志、检委会专职委员；\n驻院纪检监察组，机关各内设机构、各直属事业单位。"], ["最高人民检察院办公厅                    2018年12月29日印发"]]]

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民检察院关于认定累犯如何确定刑罚执行完毕以后“五年以内”起始日期的批复", category := "司法解释",
    published := "2018-01-28", effective := "2018-12-30", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_2c90e5b96c128b4c016c463d266a027a
