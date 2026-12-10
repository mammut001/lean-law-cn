-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.Corpus.JudicialInterpretation.D_ff8080816fbc57c10170a89fe483440f

/-! # 最高人民法院 最高人民检察院关于缓刑犯在考验期满后五年内再犯应当判处有期徒刑以上刑罚之罪应否认定为累犯问题的批复

司法解释。最高人民法院、最高人民检察院，2020-01-17 公布，2020-01-20 施行；有效。

文本来源：国家法律法规数据库（flk.npc.gov.cn）编号 `ff8080816fbc57c10170a89fe483440f` 的官方 docx，SHA-256 `ea5e6b61ce0a872a0fa5e5d673298b9b71bb087a4d6617dc0d87e51f5ae1183c`。

全文不分条，放在 `preamble` 里。

原文有 1 个表格，在 `tables` 里；正文里在表格的位置写“〔表N〕”。 -/

/-- 第一条之前的文字（序言、公告，或者不分条的全文）。 -/
def preamble : List String :=
  ["各省、自治区、直辖市高级人民法院、人民检察院，解放军军事法院、军事检察院，新疆维吾尔自治区高级人民法院生产建设兵团分院、新疆生产建设兵团人民检察院：",
   "近来，部分省、自治区、直辖市高级人民法院、人民检察院请示缓刑犯在考验期满后五年内再犯应当判处有期徒刑以上刑罚之罪应否认定为累犯的问题。经研究，批复如下：",
   "被判处有期徒刑宣告缓刑的犯罪分子，在缓刑考验期满后五年内再犯应当判处有期徒刑以上刑罚之罪的，因前罪判处的有期徒刑并未执行，不具备刑法第六十五条规定的“刑罚执行完毕”的要件，故不应认定为累犯，但可作为对新罪确定刑罚的酌定从重情节予以考虑。",
   "此复。",
   "〔表1〕"]

/-- 附件。 -/
def appendix : List String :=
  []

/-- 表格（每个表格若干行，每行若干格），在正文里的位置写作“〔表N〕”。 -/
def tables : List (List (List String)) :=
  [[["最高人民检察院办公厅                     2020年1月17日印发"]]]

/-- 这份文件。 -/
def doc : Doc :=
  { title := "最高人民法院 最高人民检察院关于缓刑犯在考验期满后五年内再犯应当判处有期徒刑以上刑罚之罪应否认定为累犯问题的批复", category := "司法解释",
    published := "2020-01-17", effective := "2020-01-20", status := "有效",
    preamble := preamble, articles := [], appendix := appendix,
    tables := tables }

end LeanLawCn.Corpus.JudicialInterpretation.D_ff8080816fbc57c10170a89fe483440f
