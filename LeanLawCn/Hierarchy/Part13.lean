-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Hierarchy.Defs
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e98bd016f41f2862e0211
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819150415e01916e74b4e654ed
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818192289516019240c1c890324a
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181923a4d0c019240cdec8b09f8
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181927f0e7b0194489e84d768fe
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181927f0e7b0195d1a1c52d0287
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818197ef49f7019806d560103fc2
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818197ef49f7019806db5eea4016
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181981cf0ec019831790a392ff0
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818198a7eafa0199329bcc11687f
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818198a7ecd40198ac61fee71f10
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819998eb470199e6b3a1dd203b
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819c0d2ddb019c2283c18778f7
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b44c019e5e4fde1a4a49
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b44c019e638a4f7b7028
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b493019e5e72927050fb
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf63c7c0343
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf64f28039d
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7670606ef
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f
import LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1c5dbc0f106d
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f20f16ee11737
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f217645451b35
import LeanLawCn.Corpus.Law.D_ff8080816f3cbb3c016f46242d6127ed
import LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547
import LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557
import LeanLawCn.Corpus.Law.D_ff8081817f072a2e017f0b66fb640166
import LeanLawCn.Corpus.Law.D_ff8081818234ccb501829f46c6ac2a5a
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.Corpus.Law.D_ff808181927b2d1a01930c4a79406d06
import LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437
import LeanLawCn.LaborContractLaw.Skeleton

set_option trace.profiler true
set_option trace.profiler.threshold 2000

namespace LeanLawCn.Hierarchy.Part13
open LeanLawCn.Hierarchy

/-- 第 14 组制定依据（40 处）。 -/
def bases : List Basis :=
  [{ lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b493019e5e72927050fb.doc, loc := .preamble 1,
      pre := "为正确审理道路交通事故损害赔偿案件，根据《中华人民共和国民法典》、《中华人民共和国道路交通安全法》、《中华人民共和国保险法》、", name := "《中华人民共和国民事诉讼法》",
      post := "等法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b44c019e5e4fde1a4a49.doc, loc := .preamble 1,
      pre := "为正确适用行政诉讼起诉期限的规定，保障公民、法人或者其他组织依法及时行使诉权，根据", name := "《中华人民共和国行政诉讼法》",
      post := "等法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b44c019e638a4f7b7028.doc, loc := .preamble 1,
      pre := "为依法惩处严重侵害知识产权行为，严格落实知识产权惩罚性赔偿制度，根据", name := "《中华人民共和国民法典》",
      post := "、《中华人民共和国著作权法》、《中华人民共和国商标法》、《中华人民共和国专利法》、《中华人民共和国反不正当竞争法》、《中华人民共和国种子法》、《中华人民共和国民事诉讼法》等有关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b44c019e638a4f7b7028.doc, loc := .preamble 1,
      pre := "为依法惩处严重侵害知识产权行为，严格落实知识产权惩罚性赔偿制度，根据《中华人民共和国民法典》、", name := "《中华人民共和国著作权法》",
      post := "、《中华人民共和国商标法》、《中华人民共和国专利法》、《中华人民共和国反不正当竞争法》、《中华人民共和国种子法》、《中华人民共和国民事诉讼法》等有关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4766bab1557.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b44c019e638a4f7b7028.doc, loc := .preamble 1,
      pre := "为依法惩处严重侵害知识产权行为，严格落实知识产权惩罚性赔偿制度，根据《中华人民共和国民法典》、《中华人民共和国著作权法》、", name := "《中华人民共和国商标法》",
      post := "、《中华人民共和国专利法》、《中华人民共和国反不正当竞争法》、《中华人民共和国种子法》、《中华人民共和国民事诉讼法》等有关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f217645451b35.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b44c019e638a4f7b7028.doc, loc := .preamble 1,
      pre := "为依法惩处严重侵害知识产权行为，严格落实知识产权惩罚性赔偿制度，根据《中华人民共和国民法典》、《中华人民共和国著作权法》、《中华人民共和国商标法》、", name := "《中华人民共和国专利法》",
      post := "、《中华人民共和国反不正当竞争法》、《中华人民共和国种子法》、《中华人民共和国民事诉讼法》等有关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b44c019e638a4f7b7028.doc, loc := .preamble 1,
      pre := "为依法惩处严重侵害知识产权行为，严格落实知识产权惩罚性赔偿制度，根据《中华人民共和国民法典》、《中华人民共和国著作权法》、《中华人民共和国商标法》、《中华人民共和国专利法》、", name := "《中华人民共和国反不正当竞争法》",
      post := "、《中华人民共和国种子法》、《中华人民共和国民事诉讼法》等有关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b44c019e638a4f7b7028.doc, loc := .preamble 1,
      pre := "为依法惩处严重侵害知识产权行为，严格落实知识产权惩罚性赔偿制度，根据《中华人民共和国民法典》、《中华人民共和国著作权法》、《中华人民共和国商标法》、《中华人民共和国专利法》、《中华人民共和国反不正当竞争法》、", name := "《中华人民共和国种子法》",
      post := "、《中华人民共和国民事诉讼法》等有关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8081817f072a2e017f0b66fb640166.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819e48b44c019e638a4f7b7028.doc, loc := .preamble 1,
      pre := "为依法惩处严重侵害知识产权行为，严格落实知识产权惩罚性赔偿制度，根据《中华人民共和国民法典》、《中华人民共和国著作权法》、《中华人民共和国商标法》、《中华人民共和国专利法》、《中华人民共和国反不正当竞争法》、《中华人民共和国种子法》、", name := "《中华人民共和国民事诉讼法》",
      post := "等有关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819c0d2ddb019c2283c18778f7.doc, loc := .preamble 2,
      pre := "为正确审理矿产资源纠纷案件，加强矿产资源和生态环境保护，依法保护当事人合法权益，维护市场秩序和交易安全，根据", name := "《中华人民共和国民法典》",
      post := "、《中华人民共和国矿产资源法》等法律的规定，结合审判实际，制定本解释。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819c0d2ddb019c2283c18778f7.doc, loc := .preamble 2,
      pre := "为正确审理矿产资源纠纷案件，加强矿产资源和生态环境保护，依法保护当事人合法权益，维护市场秩序和交易安全，根据《中华人民共和国民法典》、", name := "《中华人民共和国矿产资源法》",
      post := "等法律的规定，结合审判实际，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff808181927b2d1a01930c4a79406d06.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819998eb470199e6b3a1dd203b.doc, loc := .preamble 2,
      pre := "为加强互联网法院建设，优化完善互联网法院的案件管辖，进一步发挥互联网法院司法便民利民、公正高效便捷解纷、强化网络空间依法治理、服务保障数字经济健康发展的功能作用，根据", name := "《中华人民共和国民事诉讼法》",
      post := "、《中华人民共和国行政诉讼法》等规定，结合审判工作实际，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819998eb470199e6b3a1dd203b.doc, loc := .preamble 2,
      pre := "为加强互联网法院建设，优化完善互联网法院的案件管辖，进一步发挥互联网法院司法便民利民、公正高效便捷解纷、强化网络空间依法治理、服务保障数字经济健康发展的功能作用，根据《中华人民共和国民事诉讼法》、", name := "《中华人民共和国行政诉讼法》",
      post := "等规定，结合审判工作实际，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818198a7eafa0199329bcc11687f.doc, loc := .preamble 2,
      pre := "为正确审理劳动争议案件，根据", name := "《中华人民共和国民法典》",
      post := "《中华人民共和国劳动法》《中华人民共和国劳动合同法》《中华人民共和国民事诉讼法》《中华人民共和国劳动争议调解仲裁法》等相关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818198a7eafa0199329bcc11687f.doc, loc := .preamble 2,
      pre := "为正确审理劳动争议案件，根据《中华人民共和国民法典》", name := "《中华人民共和国劳动法》",
      post := "《中华人民共和国劳动合同法》《中华人民共和国民事诉讼法》《中华人民共和国劳动争议调解仲裁法》等相关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f20f16ee11737.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818198a7eafa0199329bcc11687f.doc, loc := .preamble 2,
      pre := "为正确审理劳动争议案件，根据《中华人民共和国民法典》《中华人民共和国劳动法》", name := "《中华人民共和国劳动合同法》",
      post := "《中华人民共和国民事诉讼法》《中华人民共和国劳动争议调解仲裁法》等相关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.LaborContractLaw.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818198a7eafa0199329bcc11687f.doc, loc := .preamble 2,
      pre := "为正确审理劳动争议案件，根据《中华人民共和国民法典》《中华人民共和国劳动法》《中华人民共和国劳动合同法》", name := "《中华人民共和国民事诉讼法》",
      post := "《中华人民共和国劳动争议调解仲裁法》等相关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818198a7eafa0199329bcc11687f.doc, loc := .preamble 2,
      pre := "为正确审理劳动争议案件，根据《中华人民共和国民法典》《中华人民共和国劳动法》《中华人民共和国劳动合同法》《中华人民共和国民事诉讼法》", name := "《中华人民共和国劳动争议调解仲裁法》",
      post := "等相关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf64f28039d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818198a7ecd40198ac61fee71f10.doc, loc := .preamble 2,
      pre := "为正确审理执行异议之诉案件，依法保护当事人合法权益，根据", name := "《中华人民共和国民法典》",
      post := "《中华人民共和国民事诉讼法》《中华人民共和国企业破产法》等法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818198a7ecd40198ac61fee71f10.doc, loc := .preamble 2,
      pre := "为正确审理执行异议之诉案件，依法保护当事人合法权益，根据《中华人民共和国民法典》", name := "《中华人民共和国民事诉讼法》",
      post := "《中华人民共和国企业破产法》等法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818198a7ecd40198ac61fee71f10.doc, loc := .preamble 2,
      pre := "为正确审理执行异议之诉案件，依法保护当事人合法权益，根据《中华人民共和国民法典》《中华人民共和国民事诉讼法》", name := "《中华人民共和国企业破产法》",
      post := "等法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf63c7c0343.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818197ef49f7019806db5eea4016.doc, loc := .preamble 2,
      pre := "为正确审理政府信息公开行政案件，根据", name := "《中华人民共和国行政诉讼法》",
      post := "（以下简称行政诉讼法）、《中华人民共和国政府信息公开条例》（以下简称政府信息公开条例）等法律、行政法规的规定，结合行政审判工作实际，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818197ef49f7019806db5eea4016.doc, loc := .preamble 2,
      pre := "为正确审理政府信息公开行政案件，根据《中华人民共和国行政诉讼法》（以下简称行政诉讼法）、", name := "《中华人民共和国政府信息公开条例》",
      post := "（以下简称政府信息公开条例）等法律、行政法规的规定，结合行政审判工作实际，制定本解释。",
      upper := LeanLawCn.Corpus.AdministrativeRegulation.D_ff8080816f3e98bd016f41f2862e0211.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818197ef49f7019806d560103fc2.doc, loc := .preamble 2,
      pre := "根据", name := "《中华人民共和国人民法院组织法》",
      post := "《中华人民共和国民事诉讼法》等法律规定，结合审判实践，就军事法院管辖民事案件有关问题，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1c5dbc0f106d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818197ef49f7019806d560103fc2.doc, loc := .preamble 2,
      pre := "根据《中华人民共和国人民法院组织法》", name := "《中华人民共和国民事诉讼法》",
      post := "等法律规定，结合审判实践，就军事法院管辖民事案件有关问题，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181927f0e7b0195d1a1c52d0287.doc, loc := .preamble 2,
      pre := "为正确审理预付式消费民事纠纷案件，保护消费者和经营者权益，根据", name := "《中华人民共和国民法典》",
      post := "《中华人民共和国消费者权益保护法》《中华人民共和国民事诉讼法》等法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181927f0e7b0195d1a1c52d0287.doc, loc := .preamble 2,
      pre := "为正确审理预付式消费民事纠纷案件，保护消费者和经营者权益，根据《中华人民共和国民法典》", name := "《中华人民共和国消费者权益保护法》",
      post := "《中华人民共和国民事诉讼法》等法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7670606ef.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181927f0e7b0195d1a1c52d0287.doc, loc := .preamble 2,
      pre := "为正确审理预付式消费民事纠纷案件，保护消费者和经营者权益，根据《中华人民共和国民法典》《中华人民共和国消费者权益保护法》", name := "《中华人民共和国民事诉讼法》",
      post := "等法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181981cf0ec019831790a392ff0.doc, loc := .preamble 2,
      pre := "为正确审理婚姻家庭纠纷案件，根据", name := "《中华人民共和国民法典》",
      post := "《中华人民共和国民事诉讼法》等相关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181981cf0ec019831790a392ff0.doc, loc := .preamble 2,
      pre := "为正确审理婚姻家庭纠纷案件，根据《中华人民共和国民法典》", name := "《中华人民共和国民事诉讼法》",
      post := "等相关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181927f0e7b0194489e84d768fe.doc, loc := .preamble 0,
      pre := "为正确审理认可和执行台湾地区法院民事判决案件，依法保障海峡两岸民事主体的合法权益，根据", name := "民事诉讼法",
      post := "等相关法律规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181923a4d0c019240cdec8b09f8.doc, loc := .preamble 2,
      pre := "为正确审理侵权责任纠纷案件，根据", name := "《中华人民共和国民法典》",
      post := "、《中华人民共和国民事诉讼法》等法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181923a4d0c019240cdec8b09f8.doc, loc := .preamble 2,
      pre := "为正确审理侵权责任纠纷案件，根据《中华人民共和国民法典》、", name := "《中华人民共和国民事诉讼法》",
      post := "等法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818192289516019240c1c890324a.doc, loc := .preamble 2,
      pre := "为正确审理食品药品惩罚性赔偿纠纷案件，依法保护食品药品安全和消费者合法权益，根据", name := "《中华人民共和国民法典》",
      post := "、《中华人民共和国消费者权益保护法》、《中华人民共和国食品安全法》、《中华人民共和国药品管理法》等法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818192289516019240c1c890324a.doc, loc := .preamble 2,
      pre := "为正确审理食品药品惩罚性赔偿纠纷案件，依法保护食品药品安全和消费者合法权益，根据《中华人民共和国民法典》、", name := "《中华人民共和国消费者权益保护法》",
      post := "、《中华人民共和国食品安全法》、《中华人民共和国药品管理法》等法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7670606ef.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818192289516019240c1c890324a.doc, loc := .preamble 2,
      pre := "为正确审理食品药品惩罚性赔偿纠纷案件，依法保护食品药品安全和消费者合法权益，根据《中华人民共和国民法典》、《中华人民共和国消费者权益保护法》、", name := "《中华人民共和国食品安全法》",
      post := "、《中华人民共和国药品管理法》等法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818192289516019240c1c890324a.doc, loc := .preamble 2,
      pre := "为正确审理食品药品惩罚性赔偿纠纷案件，依法保护食品药品安全和消费者合法权益，根据《中华人民共和国民法典》、《中华人民共和国消费者权益保护法》、《中华人民共和国食品安全法》、", name := "《中华人民共和国药品管理法》",
      post := "等法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8080816f3cbb3c016f46242d6127ed.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819150415e01916e74b4e654ed.doc, loc := .preamble 2,
      pre := "为维护市场公平竞争秩序，依法公正高效审理垄断民事纠纷案件，根据", name := "《中华人民共和国民法典》",
      post := "、《中华人民共和国反垄断法》、《中华人民共和国民事诉讼法》等有关法律规定，制定本解释。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819150415e01916e74b4e654ed.doc, loc := .preamble 2,
      pre := "为维护市场公平竞争秩序，依法公正高效审理垄断民事纠纷案件，根据《中华人民共和国民法典》、", name := "《中华人民共和国反垄断法》",
      post := "、《中华人民共和国民事诉讼法》等有关法律规定，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818234ccb501829f46c6ac2a5a.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081819150415e01916e74b4e654ed.doc, loc := .preamble 2,
      pre := "为维护市场公平竞争秩序，依法公正高效审理垄断民事纠纷案件，根据《中华人民共和国民法典》、《中华人民共和国反垄断法》、", name := "《中华人民共和国民事诉讼法》",
      post := "等有关法律规定，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc }]

/-- 每一处依据的写法都出自本文件那一款原文。 -/
theorem quoted : bases.all Basis.quoted = true := by decide +kernel

/-- 依据的位阶都不低于本文件。 -/
theorem not_lower : bases.all (fun b => b.higher || b.same) = true := by decide +kernel

end LeanLawCn.Hierarchy.Part13
