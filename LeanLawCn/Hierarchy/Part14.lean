-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Hierarchy.Defs
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.Decision.D_ff8081817f3acb4b017f40076973057e
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d2c0af9e2339
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d80b195040af
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d2930fd1225a
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d29684da22aa
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d65a7e48303f
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d7e56efb41b3
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d7efd910420a
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181d823c50181ffd1b39b5e54
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818364d90301837cd35c6538e5
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181862ee02d01863a5b52143c38
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181862ee02d01863a623c403c58
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818188c8b06b01899136d1d20bbc
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818a1cb546018acf07c69e1be5
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818bd27b26018bfbac49d92cda
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818c24e05b018c814e6de45ab5
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818d170bdb018d1b9c1213139f
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818e750bc6018e88e936a263ea
import LeanLawCn.Corpus.JudicialInterpretation.D_ff808181900f8e9401900f9ca062007f
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf714ae05c3
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7670606ef
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7f9d60889
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf89dfc0b4f
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf8af050b81
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1c5dbc0f106d
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351
import LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e32b94d7de6
import LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92
import LeanLawCn.Corpus.Law.D_ff80818188d7430b0189019c15ee0943
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07
import LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437

set_option trace.profiler true
set_option trace.profiler.threshold 2000

namespace LeanLawCn.Hierarchy.Part14
open LeanLawCn.Hierarchy

/-- 第 15 组制定依据（40 处）。 -/
def bases : List Basis :=
  [{ lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181900f8e9401900f9ca062007f.doc, loc := .preamble 3,
      pre := "为确保依法公正办理减刑、假释案件，正确处理减刑、假释与财产性判项执行的关系，根据", name := "《中华人民共和国刑法》",
      post := "、《中华人民共和国刑事诉讼法》等法律规定，结合司法实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff808181796a636a0179822a19640c92.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181900f8e9401900f9ca062007f.doc, loc := .preamble 3,
      pre := "为确保依法公正办理减刑、假释案件，正确处理减刑、假释与财产性判项执行的关系，根据《中华人民共和国刑法》、", name := "《中华人民共和国刑事诉讼法》",
      post := "等法律规定，结合司法实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818e750bc6018e88e936a263ea.doc, loc := .preamble 2,
      pre := "为正确审理涉彩礼纠纷案件，根据", name := "《中华人民共和国民法典》",
      post := "、《中华人民共和国民事诉讼法》等法律规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818e750bc6018e88e936a263ea.doc, loc := .preamble 2,
      pre := "为正确审理涉彩礼纠纷案件，根据《中华人民共和国民法典》、", name := "《中华人民共和国民事诉讼法》",
      post := "等法律规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818d170bdb018d1b9c1213139f.doc, loc := .preamble 2,
      pre := "为正确审理涉外民商事案件，根据", name := "《中华人民共和国对外关系法》",
      post := "、《中华人民共和国涉外民事关系法律适用法》等法律，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff80818188d7430b0189019c15ee0943.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818d170bdb018d1b9c1213139f.doc, loc := .preamble 2,
      pre := "为正确审理涉外民商事案件，根据《中华人民共和国对外关系法》、", name := "《中华人民共和国涉外民事关系法律适用法》",
      post := "等法律，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf714ae05c3.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818c24e05b018c814e6de45ab5.doc, loc := .preamble 2,
      pre := "为正确审理合同纠纷案件以及非因合同产生的债权债务关系纠纷案件，依法保护当事人的合法权益，根据", name := "《中华人民共和国民法典》",
      post := "、《中华人民共和国民事诉讼法》等相关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818c24e05b018c814e6de45ab5.doc, loc := .preamble 2,
      pre := "为正确审理合同纠纷案件以及非因合同产生的债权债务关系纠纷案件，依法保护当事人的合法权益，根据《中华人民共和国民法典》、", name := "《中华人民共和国民事诉讼法》",
      post := "等相关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818bd27b26018bfbac49d92cda.doc, loc := .preamble 2,
      pre := "为进一步加强和规范综合治理类司法建议工作，更好发挥审判机关在国家和社会治理中的重要作用，根据", name := "《中华人民共和国人民法院组织法》",
      post := "等法律规定，结合人民法院工作实际，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1c5dbc0f106d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818a1cb546018acf07c69e1be5.doc, loc := .preamble 2,
      pre := "为依法妥善审理环境资源案件，规范和保障具有专门知识的人民陪审员参加环境资源案件审判活动，根据", name := "《中华人民共和国刑事诉讼法》",
      post := "《中华人民共和国民事诉讼法》《中华人民共和国行政诉讼法》《中华人民共和国人民陪审员法》等法律的规定，结合环境资源案件特点和审判实际，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818a1cb546018acf07c69e1be5.doc, loc := .preamble 2,
      pre := "为依法妥善审理环境资源案件，规范和保障具有专门知识的人民陪审员参加环境资源案件审判活动，根据《中华人民共和国刑事诉讼法》", name := "《中华人民共和国民事诉讼法》",
      post := "《中华人民共和国行政诉讼法》《中华人民共和国人民陪审员法》等法律的规定，结合环境资源案件特点和审判实际，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818a1cb546018acf07c69e1be5.doc, loc := .preamble 2,
      pre := "为依法妥善审理环境资源案件，规范和保障具有专门知识的人民陪审员参加环境资源案件审判活动，根据《中华人民共和国刑事诉讼法》《中华人民共和国民事诉讼法》", name := "《中华人民共和国行政诉讼法》",
      post := "《中华人民共和国人民陪审员法》等法律的规定，结合环境资源案件特点和审判实际，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818a1cb546018acf07c69e1be5.doc, loc := .preamble 2,
      pre := "为依法妥善审理环境资源案件，规范和保障具有专门知识的人民陪审员参加环境资源案件审判活动，根据《中华人民共和国刑事诉讼法》《中华人民共和国民事诉讼法》《中华人民共和国行政诉讼法》", name := "《中华人民共和国人民陪审员法》",
      post := "等法律的规定，结合环境资源案件特点和审判实际，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf89dfc0b4f.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818188c8b06b01899136d1d20bbc.doc, loc := .preamble 2,
      pre := "为正确适用国家赔偿请求时效制度的规定，保障赔偿请求人的合法权益，依照", name := "《中华人民共和国国家赔偿法》",
      post := "的规定，结合司法赔偿审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181862ee02d01863a623c403c58.doc, loc := .preamble 2,
      pre := "为服务和保障成渝地区双城经济圈及西部金融中心建设，进一步明确成渝金融法院案件管辖的具体范围，根据", name := "《中华人民共和国民事诉讼法》",
      post := "《中华人民共和国行政诉讼法》《全国人民代表大会常务委员会关于设立成渝金融法院的决定》等规定，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181862ee02d01863a623c403c58.doc, loc := .preamble 2,
      pre := "为服务和保障成渝地区双城经济圈及西部金融中心建设，进一步明确成渝金融法院案件管辖的具体范围，根据《中华人民共和国民事诉讼法》", name := "《中华人民共和国行政诉讼法》",
      post := "《全国人民代表大会常务委员会关于设立成渝金融法院的决定》等规定，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181862ee02d01863a623c403c58.doc, loc := .preamble 2,
      pre := "为服务和保障成渝地区双城经济圈及西部金融中心建设，进一步明确成渝金融法院案件管辖的具体范围，根据《中华人民共和国民事诉讼法》《中华人民共和国行政诉讼法》", name := "《全国人民代表大会常务委员会关于设立成渝金融法院的决定》",
      post := "等规定，制定本规定。",
      upper := LeanLawCn.Corpus.Decision.D_ff8081817f3acb4b017f40076973057e.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff808181862ee02d01863a5b52143c38.doc, loc := .preamble 2,
      pre := "为依法保护中外当事人合法权益，便利当事人诉讼，进一步提升涉外民商事审判质效，根据", name := "《中华人民共和国民事诉讼法》",
      post := "的规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818364d90301837cd35c6538e5.doc, loc := .preamble 1,
      pre := "为正确办理人身安全保护令案件，及时保护家庭暴力受害人的合法权益，根据", name := "《中华人民共和国民法典》",
      post := "《中华人民共和国反家庭暴力法》《中华人民共和国民事诉讼法》等相关法律规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818364d90301837cd35c6538e5.doc, loc := .preamble 1,
      pre := "为正确办理人身安全保护令案件，及时保护家庭暴力受害人的合法权益，根据《中华人民共和国民法典》", name := "《中华人民共和国反家庭暴力法》",
      post := "《中华人民共和国民事诉讼法》等相关法律规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7f9d60889.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081818364d90301837cd35c6538e5.doc, loc := .preamble 1,
      pre := "为正确办理人身安全保护令案件，及时保护家庭暴力受害人的合法权益，根据《中华人民共和国民法典》《中华人民共和国反家庭暴力法》", name := "《中华人民共和国民事诉讼法》",
      post := "等相关法律规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181d823c50181ffd1b39b5e54.doc, loc := .preamble 0,
      pre := "为正确审理人身损害赔偿案件，依法保护当事人的合法权益，根据", name := "《中华人民共和国民法典》",
      post := "《中华人民共和国民事诉讼法》等有关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181d823c50181ffd1b39b5e54.doc, loc := .preamble 0,
      pre := "为正确审理人身损害赔偿案件，依法保护当事人的合法权益，根据《中华人民共和国民法典》", name := "《中华人民共和国民事诉讼法》",
      post := "等有关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d80b195040af.doc, loc := .preamble 2,
      pre := "为进一步完善知识产权案件管辖制度，合理定位四级法院审判职能，根据", name := "《中华人民共和国民事诉讼法》",
      post := "《中华人民共和国行政诉讼法》等法律规定，结合知识产权审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d80b195040af.doc, loc := .preamble 2,
      pre := "为进一步完善知识产权案件管辖制度，合理定位四级法院审判职能，根据《中华人民共和国民事诉讼法》", name := "《中华人民共和国行政诉讼法》",
      post := "等法律规定，结合知识产权审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d7efd910420a.doc, loc := .preamble 2,
      pre := "为保护公民、法人和其他组织的合法权益，监督行政机关依法履行行政赔偿义务，确保人民法院公正、及时审理行政赔偿案件，实质化解行政赔偿争议，根据", name := "《中华人民共和国行政诉讼法》",
      post := "（以下简称行政诉讼法）《中华人民共和国国家赔偿法》（以下简称国家赔偿法）等法律规定，结合行政审判工作实际，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d7efd910420a.doc, loc := .preamble 2,
      pre := "为保护公民、法人和其他组织的合法权益，监督行政机关依法履行行政赔偿义务，确保人民法院公正、及时审理行政赔偿案件，实质化解行政赔偿争议，根据《中华人民共和国行政诉讼法》（以下简称行政诉讼法）", name := "《中华人民共和国国家赔偿法》",
      post := "（以下简称国家赔偿法）等法律规定，结合行政审判工作实际，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d7e56efb41b3.doc, loc := .preamble 2,
      pre := "为正确审理因不正当竞争行为引发的民事案件，根据", name := "《中华人民共和国民法典》",
      post := "《中华人民共和国反不正当竞争法》《中华人民共和国民事诉讼法》等有关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d7e56efb41b3.doc, loc := .preamble 2,
      pre := "为正确审理因不正当竞争行为引发的民事案件，根据《中华人民共和国民法典》", name := "《中华人民共和国反不正当竞争法》",
      post := "《中华人民共和国民事诉讼法》等有关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff808181971552b40197b1016efc5437.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d7e56efb41b3.doc, loc := .preamble 2,
      pre := "为正确审理因不正当竞争行为引发的民事案件，根据《中华人民共和国民法典》《中华人民共和国反不正当竞争法》", name := "《中华人民共和国民事诉讼法》",
      post := "等有关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d65a7e48303f.doc, loc := .preamble 1,
      pre := "为正确审理网络消费纠纷案件，依法保护消费者合法权益，促进网络经济健康持续发展，根据", name := "《中华人民共和国民法典》",
      post := "《中华人民共和国消费者权益保护法》《中华人民共和国电子商务法》《中华人民共和国民事诉讼法》等法律规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d65a7e48303f.doc, loc := .preamble 1,
      pre := "为正确审理网络消费纠纷案件，依法保护消费者合法权益，促进网络经济健康持续发展，根据《中华人民共和国民法典》", name := "《中华人民共和国消费者权益保护法》",
      post := "《中华人民共和国电子商务法》《中华人民共和国民事诉讼法》等法律规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7670606ef.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d65a7e48303f.doc, loc := .preamble 1,
      pre := "为正确审理网络消费纠纷案件，依法保护消费者合法权益，促进网络经济健康持续发展，根据《中华人民共和国民法典》《中华人民共和国消费者权益保护法》", name := "《中华人民共和国电子商务法》",
      post := "《中华人民共和国民事诉讼法》等法律规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf8af050b81.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d65a7e48303f.doc, loc := .preamble 1,
      pre := "为正确审理网络消费纠纷案件，依法保护消费者合法权益，促进网络经济健康持续发展，根据《中华人民共和国民法典》《中华人民共和国消费者权益保护法》《中华人民共和国电子商务法》", name := "《中华人民共和国民事诉讼法》",
      post := "等法律规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d2c0af9e2339.doc, loc := .preamble 2,
      pre := "为正确审理民事案件，依法保护民事主体的合法权益，维护社会和经济秩序，根据", name := "《中华人民共和国民法典》",
      post := "《中华人民共和国民事诉讼法》等相关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdceb30181d2c0af9e2339.doc, loc := .preamble 2,
      pre := "为正确审理民事案件，依法保护民事主体的合法权益，维护社会和经济秩序，根据《中华人民共和国民法典》", name := "《中华人民共和国民事诉讼法》",
      post := "等相关法律规定，结合审判实践，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d29684da22aa.doc, loc := .preamble 2,
      pre := "为正确审理涉执行司法赔偿案件，保障公民、法人和其他组织的合法权益，根据", name := "《中华人民共和国国家赔偿法》",
      post := "等法律规定，结合人民法院国家赔偿审判和执行工作实际，制定本解释。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf74c26069f.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d2930fd1225a.doc, loc := .preamble 1,
      pre := "为正确审理证券市场虚假陈述侵权民事赔偿案件，规范证券发行和交易行为，保护投资者合法权益，维护公开、公平、公正的证券市场秩序，根据", name := "《中华人民共和国民法典》",
      post := "《中华人民共和国证券法》《中华人民共和国公司法》《中华人民共和国民事诉讼法》等法律规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d2930fd1225a.doc, loc := .preamble 1,
      pre := "为正确审理证券市场虚假陈述侵权民事赔偿案件，规范证券发行和交易行为，保护投资者合法权益，维护公开、公平、公正的证券市场秩序，根据《中华人民共和国民法典》", name := "《中华人民共和国证券法》",
      post := "《中华人民共和国公司法》《中华人民共和国民事诉讼法》等法律规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff80808171e9e18101727e32b94d7de6.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d2930fd1225a.doc, loc := .preamble 1,
      pre := "为正确审理证券市场虚假陈述侵权民事赔偿案件，规范证券发行和交易行为，保护投资者合法权益，维护公开、公平、公正的证券市场秩序，根据《中华人民共和国民法典》《中华人民共和国证券法》", name := "《中华人民共和国公司法》",
      post := "《中华人民共和国民事诉讼法》等法律规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07.doc }]

/-- 每一处依据的写法都出自本文件那一款原文。 -/
theorem quoted : bases.all Basis.quoted = true := by decide +kernel

/-- 依据的位阶都不低于本文件。 -/
theorem not_lower : bases.all (fun b => b.higher || b.same) = true := by decide +kernel

end LeanLawCn.Hierarchy.Part14
