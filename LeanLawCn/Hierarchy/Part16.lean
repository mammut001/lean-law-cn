-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Hierarchy.Defs
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.Decision.D_ff8080817703add20177195394282057
import LeanLawCn.Corpus.Decision.D_ff808081774c7a3d017770103f5518e8
import LeanLawCn.Corpus.Decision.D_ff808081777d07c501778990d3a60f43
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e75f880178006736f21aaf
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e75f88017800739d621b12
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179ad228936148a
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b09685cf1802
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b09931031825
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179abdd151e0ffe
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179b0a6f0ae1888
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179b0ffcd7a1965
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179b1ad2c591ae4
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179abacd81117d3
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179abe28813190c
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179abe49b221924
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ad1d60f82220
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179b094a0622b0f
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818179f5d2480179fa3b2d930427
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818179f5d2480179fa51516904a9
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b969375017b9ba43b3d0a2f
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96962b017b9bad853d0c51
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96971c017b9ba5934011b6
import LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf60a1b023f
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf64f28039d
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f20f16ee11737
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f217645451b35
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437
import LeanLawCn.LaborContractLaw.Skeleton

set_option trace.profiler true
set_option trace.profiler.threshold 2000

namespace LeanLawCn.Hierarchy.Part16
open LeanLawCn.Hierarchy

/-- 第 17 组制定依据（40 处）。 -/
def bases : List Basis :=
  [{ lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96962b017b9bad853d0c51.doc, loc := .preamble 0,
      pre := "为服务和保障上海国际金融中心建设，进一步明确上海金融法院案件管辖的具体范围，根据《中华人民共和国民事诉讼法》《中华人民共和国行政诉讼法》", name := "《全国人民代表大会常务委员会关于设立上海金融法院的决定》",
      post := "等规定，制定本规定。",
      upper := LeanLawCn.Corpus.Decision.D_ff8080817703add20177195394282057.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b969375017b9ba43b3d0a2f.doc, loc := .preamble 2,
      pre := "为切实保障当事人申请再审的权利，切实有效解决行政争议，结合人民法院行政审判工作实践，根据", name := "《中华人民共和国行政诉讼法》",
      post := "的规定，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96971c017b9ba5934011b6.doc, loc := .preamble 2,
      pre := "为服务和保障国家金融管理中心建设，进一步明确北京金融法院案件管辖的具体范围，根据", name := "《中华人民共和国民事诉讼法》",
      post := "《中华人民共和国行政诉讼法》《全国人民代表大会常务委员会关于设立北京金融法院的决定》等规定，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96971c017b9ba5934011b6.doc, loc := .preamble 2,
      pre := "为服务和保障国家金融管理中心建设，进一步明确北京金融法院案件管辖的具体范围，根据《中华人民共和国民事诉讼法》", name := "《中华人民共和国行政诉讼法》",
      post := "《全国人民代表大会常务委员会关于设立北京金融法院的决定》等规定，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96971c017b9ba5934011b6.doc, loc := .preamble 2,
      pre := "为服务和保障国家金融管理中心建设，进一步明确北京金融法院案件管辖的具体范围，根据《中华人民共和国民事诉讼法》《中华人民共和国行政诉讼法》", name := "《全国人民代表大会常务委员会关于设立北京金融法院的决定》",
      post := "等规定，制定本规定。",
      upper := LeanLawCn.Corpus.Decision.D_ff808081777d07c501778990d3a60f43.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e75f88017800739d621b12.doc, loc := .preamble 3,
      pre := "为正确审理劳动争议案件，根据", name := "《中华人民共和国民法典》",
      post := "《中华人民共和国劳动法》《中华人民共和国劳动合同法》《中华人民共和国劳动争议调解仲裁法》《中华人民共和国民事诉讼法》等相关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e75f88017800739d621b12.doc, loc := .preamble 3,
      pre := "为正确审理劳动争议案件，根据《中华人民共和国民法典》", name := "《中华人民共和国劳动法》",
      post := "《中华人民共和国劳动合同法》《中华人民共和国劳动争议调解仲裁法》《中华人民共和国民事诉讼法》等相关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f20f16ee11737.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e75f88017800739d621b12.doc, loc := .preamble 3,
      pre := "为正确审理劳动争议案件，根据《中华人民共和国民法典》《中华人民共和国劳动法》", name := "《中华人民共和国劳动合同法》",
      post := "《中华人民共和国劳动争议调解仲裁法》《中华人民共和国民事诉讼法》等相关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.LaborContractLaw.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e75f88017800739d621b12.doc, loc := .preamble 3,
      pre := "为正确审理劳动争议案件，根据《中华人民共和国民法典》《中华人民共和国劳动法》《中华人民共和国劳动合同法》", name := "《中华人民共和国劳动争议调解仲裁法》",
      post := "《中华人民共和国民事诉讼法》等相关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf64f28039d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e75f88017800739d621b12.doc, loc := .preamble 3,
      pre := "为正确审理劳动争议案件，根据《中华人民共和国民法典》《中华人民共和国劳动法》《中华人民共和国劳动合同法》《中华人民共和国劳动争议调解仲裁法》", name := "《中华人民共和国民事诉讼法》",
      post := "等相关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e75f880178006736f21aaf.doc, loc := .preamble 3,
      pre := "为正确审理婚姻家庭纠纷案件，根据", name := "《中华人民共和国民法典》",
      post := "《中华人民共和国民事诉讼法》等相关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80808177e75f880178006736f21aaf.doc, loc := .preamble 3,
      pre := "为正确审理婚姻家庭纠纷案件，根据《中华人民共和国民法典》", name := "《中华人民共和国民事诉讼法》",
      post := "等相关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818179f5d2480179fa51516904a9.doc, loc := .preamble 0,
      pre := "为了进一步规范执行和解，维护当事人、利害关系人的合法权益，根据", name := "《中华人民共和国民事诉讼法》",
      post := "等法律规定，结合执行实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179ad228936148a.doc, loc := .preamble 5,
      pre := "为正确审理注册商标、企业名称与在先权利冲突的民事纠纷案件，根据", name := "《中华人民共和国民法典》",
      post := "《中华人民共和国商标法》《中华人民共和国反不正当竞争法》和《中华人民共和国民事诉讼法》等法律的规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179ad228936148a.doc, loc := .preamble 5,
      pre := "为正确审理注册商标、企业名称与在先权利冲突的民事纠纷案件，根据《中华人民共和国民法典》", name := "《中华人民共和国商标法》",
      post := "《中华人民共和国反不正当竞争法》和《中华人民共和国民事诉讼法》等法律的规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f217645451b35.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179ad228936148a.doc, loc := .preamble 5,
      pre := "为正确审理注册商标、企业名称与在先权利冲突的民事纠纷案件，根据《中华人民共和国民法典》《中华人民共和国商标法》", name := "《中华人民共和国反不正当竞争法》",
      post := "和《中华人民共和国民事诉讼法》等法律的规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179ad228936148a.doc, loc := .preamble 5,
      pre := "为正确审理注册商标、企业名称与在先权利冲突的民事纠纷案件，根据《中华人民共和国民法典》《中华人民共和国商标法》《中华人民共和国反不正当竞争法》和", name := "《中华人民共和国民事诉讼法》",
      post := "等法律的规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ad1d60f82220.doc, loc := .preamble 5,
      pre := "为在审理侵犯商标权等民事纠纷案件中依法保护驰名商标，根据", name := "《中华人民共和国商标法》",
      post := "《中华人民共和国反不正当竞争法》《中华人民共和国民事诉讼法》等有关法律规定，结合审判实际，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f217645451b35.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ad1d60f82220.doc, loc := .preamble 5,
      pre := "为在审理侵犯商标权等民事纠纷案件中依法保护驰名商标，根据《中华人民共和国商标法》", name := "《中华人民共和国反不正当竞争法》",
      post := "《中华人民共和国民事诉讼法》等有关法律规定，结合审判实际，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179ad1d60f82220.doc, loc := .preamble 5,
      pre := "为在审理侵犯商标权等民事纠纷案件中依法保护驰名商标，根据《中华人民共和国商标法》《中华人民共和国反不正当竞争法》", name := "《中华人民共和国民事诉讼法》",
      post := "等有关法律规定，结合审判实际，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179b1ad2c591ae4.doc, loc := .preamble 4,
      pre := "为保障和方便当事人依法行使诉讼权利，保证人民法院公正、及时审理民事案件，根据", name := "《中华人民共和国民事诉讼法》",
      post := "的有关规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179b0a6f0ae1888.doc, loc := .preamble 0,
      pre := "为正确审理医疗损害责任纠纷案件，依法维护当事人的合法权益，推动构建和谐医患关系，促进卫生健康事业发展，根据", name := "《中华人民共和国民法典》",
      post := "《中华人民共和国民事诉讼法》等法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179b0a6f0ae1888.doc, loc := .preamble 0,
      pre := "为正确审理医疗损害责任纠纷案件，依法维护当事人的合法权益，推动构建和谐医患关系，促进卫生健康事业发展，根据《中华人民共和国民法典》", name := "《中华人民共和国民事诉讼法》",
      post := "等法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179b0ffcd7a1965.doc, loc := .preamble 1,
      pre := "为了保证人民法院正确调解民事案件，及时解决纠纷，保障和方便当事人依法行使诉讼权利，节约司法资源，根据", name := "《中华人民共和国民事诉讼法》",
      post := "等法律的规定，结合人民法院调解工作的经验和实际情况，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818179f5d2480179fa3b2d930427.doc, loc := .preamble 0,
      pre := "为了规范人民法院办理执行异议和复议案件，维护当事人、利害关系人和案外人的合法权益，根据", name := "民事诉讼法",
      post := "等法律规定，结合人民法院执行工作实际，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b09685cf1802.doc, loc := .preamble 0,
      pre := "为正确审理买卖合同纠纷案件，根据", name := "《中华人民共和国民法典》",
      post := "《中华人民共和国民事诉讼法》等法律的规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b09685cf1802.doc, loc := .preamble 0,
      pre := "为正确审理买卖合同纠纷案件，根据《中华人民共和国民法典》", name := "《中华人民共和国民事诉讼法》",
      post := "等法律的规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179abe49b221924.doc, loc := .preamble 3,
      pre := "为正确审理海事赔偿责任限制相关纠纷案件，依照", name := "《中华人民共和国海事诉讼特别程序法》",
      post := "《中华人民共和国海商法》的规定，结合审判实际，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf60a1b023f.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179abe49b221924.doc, loc := .preamble 3,
      pre := "为正确审理海事赔偿责任限制相关纠纷案件，依照《中华人民共和国海事诉讼特别程序法》", name := "《中华人民共和国海商法》",
      post := "的规定，结合审判实际，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179abe28813190c.doc, loc := .preamble 3,
      pre := "为正确审理海上货运代理纠纷案件，依法保护当事人合法权益，根据", name := "《中华人民共和国民法典》",
      post := "《中华人民共和国海商法》《中华人民共和国民事诉讼法》和《中华人民共和国海事诉讼特别程序法》等有关法律规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179abe28813190c.doc, loc := .preamble 3,
      pre := "为正确审理海上货运代理纠纷案件，依法保护当事人合法权益，根据《中华人民共和国民法典》", name := "《中华人民共和国海商法》",
      post := "《中华人民共和国民事诉讼法》和《中华人民共和国海事诉讼特别程序法》等有关法律规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_1349e6aadd4947fe83ff811739825d3c.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179abe28813190c.doc, loc := .preamble 3,
      pre := "为正确审理海上货运代理纠纷案件，依法保护当事人合法权益，根据《中华人民共和国民法典》《中华人民共和国海商法》", name := "《中华人民共和国民事诉讼法》",
      post := "和《中华人民共和国海事诉讼特别程序法》等有关法律规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179abe28813190c.doc, loc := .preamble 3,
      pre := "为正确审理海上货运代理纠纷案件，依法保护当事人合法权益，根据《中华人民共和国民法典》《中华人民共和国海商法》《中华人民共和国民事诉讼法》和", name := "《中华人民共和国海事诉讼特别程序法》",
      post := "等有关法律规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf60a1b023f.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df4000179abdd151e0ffe.doc, loc := .preamble 3,
      pre := "为正确审理存单纠纷案件，根据", name := "《中华人民共和国民法典》",
      post := "的有关规定和在总结审判经验的基础上，制定本规定。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179abacd81117d3.doc, loc := .preamble 0,
      pre := "为在审理民事侵权案件中正确确定精神损害赔偿责任，根据", name := "《中华人民共和国民法典》",
      post := "等有关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179b094a0622b0f.doc, loc := .preamble 0,
      pre := "为正确审理利用信息网络侵害人身权益民事纠纷案件，根据", name := "《中华人民共和国民法典》",
      post := "《全国人民代表大会常务委员会关于加强网络信息保护的决定》《中华人民共和国民事诉讼法》等法律的规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179b094a0622b0f.doc, loc := .preamble 0,
      pre := "为正确审理利用信息网络侵害人身权益民事纠纷案件，根据《中华人民共和国民法典》", name := "《全国人民代表大会常务委员会关于加强网络信息保护的决定》",
      post := "《中华人民共和国民事诉讼法》等法律的规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Decision.D_ff808081774c7a3d017770103f5518e8.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799df6140179b094a0622b0f.doc, loc := .preamble 0,
      pre := "为正确审理利用信息网络侵害人身权益民事纠纷案件，根据《中华人民共和国民法典》《全国人民代表大会常务委员会关于加强网络信息保护的决定》", name := "《中华人民共和国民事诉讼法》",
      post := "等法律的规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b09931031825.doc, loc := .preamble 0,
      pre := "为正确适用法律关于诉讼时效制度的规定，保护当事人的合法权益，依照", name := "《中华人民共和国民法典》",
      post := "《中华人民共和国民事诉讼法》等法律的规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181799def980179b09931031825.doc, loc := .preamble 0,
      pre := "为正确适用法律关于诉讼时效制度的规定，保护当事人的合法权益，依照《中华人民共和国民法典》", name := "《中华人民共和国民事诉讼法》",
      post := "等法律的规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc }]

/-- 每一处依据的写法都出自本文件那一款原文。 -/
theorem quoted : bases.all Basis.quoted = true := by decide +kernel

/-- 依据的位阶都不低于本文件。 -/
theorem not_lower : bases.all (fun b => b.higher || b.same) = true := by decide +kernel

end LeanLawCn.Hierarchy.Part16
