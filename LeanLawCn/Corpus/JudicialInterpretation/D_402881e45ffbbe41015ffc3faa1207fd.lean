-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc3faa1207fd

/-! # 最高人民检察院关于涉嫌犯罪单位被撤销、注销、吊销营业执照或者宣告破产的应如何进行追诉问题的批复

司法解释。最高人民检察院，2002-07-09 公布，2002-07-15 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `402881e45ffbbe41015ffc3faa1207fd` 的官方 docx，SHA-256 `1350ecf14522406fba3bcf4d3a0be852a8a50a3d64ce6618a337c9550d6672a7`。

全文不分条，放在 `preamble` 里。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["第一百一十一次会议通过）",
   "高检发释字〔2002〕4号",
   "四川省人民检察院：",
   "你院《关于对已注销的单位原犯罪行为是否应当追诉的请示》（川检发研〔2001〕25号）收悉。经研究，批复如下：",
   "涉嫌犯罪的单位被撤销、注销、吊销营业执照或者宣告破产的，应当根据刑法关于单位犯罪的相关规定，对实施犯罪行为的该单位直接负责的主管人员和其他直接责任人员追究刑事责任，对该单位不再追诉。",
   "此复。",
   "最高人民检察院",
   "2002年7月9日"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  []

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民检察院关于涉嫌犯罪单位被撤销、注销、吊销营业执照或者宣告破产的应如何进行追诉问题的批复", category := "司法解释",
    published := "2002-07-09", effective := "2002-07-15", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_402881e45ffbbe41015ffc3faa1207fd
