-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Hierarchy.Defs
import LeanLawCn.CivilCode.Skeleton
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817a9a35ae017abcb567301afa
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817ae10e15017af6bbdfe61f96
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b5e8945017b6279578c0912
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b969375017b9bb46a9a0d4a
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b969375017b9bb9ca520d72
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96962b017b9bad853d0c51
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96962b017b9bb009c50c6a
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96971c017b9bb65eb013bb
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96971c017b9bbbb82913ea
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817e8f9846017e9af53ccc00d2
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817e8f9846017e9b04394e0115
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817e8f9846017e9b0773e70132
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817e8f99c0017e9af07ac66ce5
import LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817e9b1ec8017e9b72bfa0009a
import LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d2930fd1225a
import LeanLawCn.Corpus.Law.D_021e7d7684474107b8f3febbb1c4f8b5
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7670606ef
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f
import LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf8af050b81
import LeanLawCn.Corpus.Law.D_58d7569a322b4eca9b22feaa4f5d7d4f
import LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1cb8515010ba
import LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351
import LeanLawCn.Corpus.Law.D_ff8080816f3cbb3c016f46242d6127ed
import LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547
import LeanLawCn.Corpus.Law.D_ff8081817f072a2e017f0b66fb640166
import LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d
import LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07

set_option trace.profiler true
set_option trace.profiler.threshold 2000

namespace LeanLawCn.Hierarchy.Part15
open LeanLawCn.Hierarchy

/-- 第 16 组制定依据（40 处）。 -/
def bases : List Basis :=
  [{ lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff80818181cdd7a70181d2930fd1225a.doc, loc := .preamble 1,
      pre := "为正确审理证券市场虚假陈述侵权民事赔偿案件，规范证券发行和交易行为，保护投资者合法权益，维护公开、公平、公正的证券市场秩序，根据《中华人民共和国民法典》《中华人民共和国证券法》《中华人民共和国公司法》", name := "《中华人民共和国民事诉讼法》",
      post := "等法律规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817e9b1ec8017e9b72bfa0009a.doc, loc := .preamble 2,
      pre := "为方便当事人及时解决纠纷，规范依托人民法院调解平台开展的在线调解活动，提高多元化解纠纷效能，根据", name := "《中华人民共和国民事诉讼法》",
      post := "《中华人民共和国行政诉讼法》《中华人民共和国刑事诉讼法》等法律的规定，结合人民法院工作实际，制定本规则。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817e9b1ec8017e9b72bfa0009a.doc, loc := .preamble 2,
      pre := "为方便当事人及时解决纠纷，规范依托人民法院调解平台开展的在线调解活动，提高多元化解纠纷效能，根据《中华人民共和国民事诉讼法》", name := "《中华人民共和国行政诉讼法》",
      post := "《中华人民共和国刑事诉讼法》等法律的规定，结合人民法院工作实际，制定本规则。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817e9b1ec8017e9b72bfa0009a.doc, loc := .preamble 2,
      pre := "为方便当事人及时解决纠纷，规范依托人民法院调解平台开展的在线调解活动，提高多元化解纠纷效能，根据《中华人民共和国民事诉讼法》《中华人民共和国行政诉讼法》", name := "《中华人民共和国刑事诉讼法》",
      post := "等法律的规定，结合人民法院工作实际，制定本规则。",
      upper := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817e8f9846017e9b0773e70132.doc, loc := .preamble 0,
      pre := "为正确审理仲裁司法审查案件，统一裁判尺度，依法保护当事人合法权益，保障仲裁发展，根据", name := "《中华人民共和国民事诉讼法》",
      post := "《中华人民共和国仲裁法》等法律规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817e8f9846017e9b0773e70132.doc, loc := .preamble 0,
      pre := "为正确审理仲裁司法审查案件，统一裁判尺度，依法保护当事人合法权益，保障仲裁发展，根据《中华人民共和国民事诉讼法》", name := "《中华人民共和国仲裁法》",
      post := "等法律规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_58d7569a322b4eca9b22feaa4f5d7d4f.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817e8f9846017e9b04394e0115.doc, loc := .preamble 2,
      pre := "为了正确处理人民法院强制执行股权中的有关问题，维护当事人、利害关系人的合法权益，根据", name := "《中华人民共和国民事诉讼法》",
      post := "《中华人民共和国公司法》等法律规定，结合执行工作实际，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817e8f9846017e9b04394e0115.doc, loc := .preamble 2,
      pre := "为了正确处理人民法院强制执行股权中的有关问题，维护当事人、利害关系人的合法权益，根据《中华人民共和国民事诉讼法》", name := "《中华人民共和国公司法》",
      post := "等法律规定，结合执行工作实际，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818c9108eb018cb6922f750c07.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817e8f9846017e9af53ccc00d2.doc, loc := .preamble 2,
      pre := "为了进一步规范人民法院司法拍卖房产行为，保护当事人合法权益，维护社会和经济秩序，依照", name := "《中华人民共和国民法典》",
      post := "《中华人民共和国民事诉讼法》等法律规定，结合司法实践，制定本规定。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817e8f9846017e9af53ccc00d2.doc, loc := .preamble 2,
      pre := "为了进一步规范人民法院司法拍卖房产行为，保护当事人合法权益，维护社会和经济秩序，依照《中华人民共和国民法典》", name := "《中华人民共和国民事诉讼法》",
      post := "等法律规定，结合司法实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817e8f99c0017e9af07ac66ce5.doc, loc := .preamble 0,
      pre := "为正确审理食品药品纠纷案件，根据", name := "《中华人民共和国民法典》",
      post := "《中华人民共和国消费者权益保护法》《中华人民共和国食品安全法》《中华人民共和国药品管理法》《中华人民共和国民事诉讼法》等法律的规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817e8f99c0017e9af07ac66ce5.doc, loc := .preamble 0,
      pre := "为正确审理食品药品纠纷案件，根据《中华人民共和国民法典》", name := "《中华人民共和国消费者权益保护法》",
      post := "《中华人民共和国食品安全法》《中华人民共和国药品管理法》《中华人民共和国民事诉讼法》等法律的规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7670606ef.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817e8f99c0017e9af07ac66ce5.doc, loc := .preamble 0,
      pre := "为正确审理食品药品纠纷案件，根据《中华人民共和国民法典》《中华人民共和国消费者权益保护法》", name := "《中华人民共和国食品安全法》",
      post := "《中华人民共和国药品管理法》《中华人民共和国民事诉讼法》等法律的规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_7b5a76d0461745a08d3f964916b87ef3.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817e8f99c0017e9af07ac66ce5.doc, loc := .preamble 0,
      pre := "为正确审理食品药品纠纷案件，根据《中华人民共和国民法典》《中华人民共和国消费者权益保护法》《中华人民共和国食品安全法》", name := "《中华人民共和国药品管理法》",
      post := "《中华人民共和国民事诉讼法》等法律的规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8080816f3cbb3c016f46242d6127ed.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817e8f99c0017e9af07ac66ce5.doc, loc := .preamble 0,
      pre := "为正确审理食品药品纠纷案件，根据《中华人民共和国民法典》《中华人民共和国消费者权益保护法》《中华人民共和国食品安全法》《中华人民共和国药品管理法》", name := "《中华人民共和国民事诉讼法》",
      post := "等法律的规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96971c017b9bbbb82913ea.doc, loc := .preamble 2,
      pre := "为正确审理使用人脸识别技术处理个人信息相关民事案件，保护当事人合法权益，促进数字经济健康发展，根据", name := "《中华人民共和国民法典》",
      post := "《中华人民共和国网络安全法》《中华人民共和国消费者权益保护法》《中华人民共和国电子商务法》《中华人民共和国民事诉讼法》等法律的规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96971c017b9bbbb82913ea.doc, loc := .preamble 2,
      pre := "为正确审理使用人脸识别技术处理个人信息相关民事案件，保护当事人合法权益，促进数字经济健康发展，根据《中华人民共和国民法典》", name := "《中华人民共和国网络安全法》",
      post := "《中华人民共和国消费者权益保护法》《中华人民共和国电子商务法》《中华人民共和国民事诉讼法》等法律的规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_021e7d7684474107b8f3febbb1c4f8b5.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96971c017b9bbbb82913ea.doc, loc := .preamble 2,
      pre := "为正确审理使用人脸识别技术处理个人信息相关民事案件，保护当事人合法权益，促进数字经济健康发展，根据《中华人民共和国民法典》《中华人民共和国网络安全法》", name := "《中华人民共和国消费者权益保护法》",
      post := "《中华人民共和国电子商务法》《中华人民共和国民事诉讼法》等法律的规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf7670606ef.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96971c017b9bbbb82913ea.doc, loc := .preamble 2,
      pre := "为正确审理使用人脸识别技术处理个人信息相关民事案件，保护当事人合法权益，促进数字经济健康发展，根据《中华人民共和国民法典》《中华人民共和国网络安全法》《中华人民共和国消费者权益保护法》", name := "《中华人民共和国电子商务法》",
      post := "《中华人民共和国民事诉讼法》等法律的规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf8af050b81.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96971c017b9bbbb82913ea.doc, loc := .preamble 2,
      pre := "为正确审理使用人脸识别技术处理个人信息相关民事案件，保护当事人合法权益，促进数字经济健康发展，根据《中华人民共和国民法典》《中华人民共和国网络安全法》《中华人民共和国消费者权益保护法》《中华人民共和国电子商务法》", name := "《中华人民共和国民事诉讼法》",
      post := "等法律的规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b5e8945017b6279578c0912.doc, loc := .para 1 0,
      pre := "为了保障和规范人民检察院依法履行行政诉讼监督职责，根据", name := "《中华人民共和国行政诉讼法》",
      post := "《中华人民共和国民事诉讼法》《中华人民共和国人民检察院组织法》和其他有关规定，结合人民检察院工作实际，制定本规则。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b5e8945017b6279578c0912.doc, loc := .para 1 0,
      pre := "为了保障和规范人民检察院依法履行行政诉讼监督职责，根据《中华人民共和国行政诉讼法》", name := "《中华人民共和国民事诉讼法》",
      post := "《中华人民共和国人民检察院组织法》和其他有关规定，结合人民检察院工作实际，制定本规则。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b5e8945017b6279578c0912.doc, loc := .para 1 0,
      pre := "为了保障和规范人民检察院依法履行行政诉讼监督职责，根据《中华人民共和国行政诉讼法》《中华人民共和国民事诉讼法》", name := "《中华人民共和国人民检察院组织法》",
      post := "和其他有关规定，结合人民检察院工作实际，制定本规则。",
      upper := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1cb8515010ba.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b969375017b9bb9ca520d72.doc, loc := .preamble 2,
      pre := "为正确审理侵害植物新品种权纠纷案件，根据", name := "《中华人民共和国民法典》",
      post := "《中华人民共和国种子法》《中华人民共和国民事诉讼法》等法律规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b969375017b9bb9ca520d72.doc, loc := .preamble 2,
      pre := "为正确审理侵害植物新品种权纠纷案件，根据《中华人民共和国民法典》", name := "《中华人民共和国种子法》",
      post := "《中华人民共和国民事诉讼法》等法律规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081817f072a2e017f0b66fb640166.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b969375017b9bb9ca520d72.doc, loc := .preamble 2,
      pre := "为正确审理侵害植物新品种权纠纷案件，根据《中华人民共和国民法典》《中华人民共和国种子法》", name := "《中华人民共和国民事诉讼法》",
      post := "等法律规定，结合审判实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96971c017b9bb65eb013bb.doc, loc := .preamble 2,
      pre := "为正确审理申请注册的药品相关的专利权纠纷民事案件，根据", name := "《中华人民共和国专利法》",
      post := "《中华人民共和国民事诉讼法》等有关法律规定，结合知识产权审判实际，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff808081752b7d430175e4651cbd1547.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96971c017b9bb65eb013bb.doc, loc := .preamble 2,
      pre := "为正确审理申请注册的药品相关的专利权纠纷民事案件，根据《中华人民共和国专利法》", name := "《中华人民共和国民事诉讼法》",
      post := "等有关法律规定，结合知识产权审判实际，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817ae10e15017af6bbdfe61f96.doc, loc := .para 1 0,
      pre := "为了规范人民检察院履行公益诉讼检察职责，加强对国家利益和社会公共利益的保护，根据", name := "《中华人民共和国人民检察院组织法》",
      post := "《中华人民共和国民事诉讼法》《中华人民共和国行政诉讼法》等法律规定，结合人民检察院工作实际，制定本规则。",
      upper := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1cb8515010ba.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817ae10e15017af6bbdfe61f96.doc, loc := .para 1 0,
      pre := "为了规范人民检察院履行公益诉讼检察职责，加强对国家利益和社会公共利益的保护，根据《中华人民共和国人民检察院组织法》", name := "《中华人民共和国民事诉讼法》",
      post := "《中华人民共和国行政诉讼法》等法律规定，结合人民检察院工作实际，制定本规则。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817ae10e15017af6bbdfe61f96.doc, loc := .para 1 0,
      pre := "为了规范人民检察院履行公益诉讼检察职责，加强对国家利益和社会公共利益的保护，根据《中华人民共和国人民检察院组织法》《中华人民共和国民事诉讼法》", name := "《中华人民共和国行政诉讼法》",
      post := "等法律规定，结合人民检察院工作实际，制定本规则。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817a9a35ae017abcb567301afa.doc, loc := .para 1 0,
      pre := "为了保障和规范人民检察院依法履行民事检察职责，根据", name := "《中华人民共和国民事诉讼法》",
      post := "《中华人民共和国人民检察院组织法》和其他有关规定，结合人民检察院工作实际，制定本规则。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817a9a35ae017abcb567301afa.doc, loc := .para 1 0,
      pre := "为了保障和规范人民检察院依法履行民事检察职责，根据《中华人民共和国民事诉讼法》", name := "《中华人民共和国人民检察院组织法》",
      post := "和其他有关规定，结合人民检察院工作实际，制定本规则。",
      upper := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1cb8515010ba.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b969375017b9bb46a9a0d4a.doc, loc := .preamble 2,
      pre := "为推进和规范在线诉讼活动，完善在线诉讼规则，依法保障当事人及其他诉讼参与人等诉讼主体的合法权利，确保公正高效审理案件，根据", name := "《中华人民共和国刑事诉讼法》",
      post := "《中华人民共和国民事诉讼法》《中华人民共和国行政诉讼法》等相关法律规定，结合人民法院工作实际，制定本规则。",
      upper := LeanLawCn.Corpus.Law.D_ff8080816f135f46016f1d1b81b01351.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b969375017b9bb46a9a0d4a.doc, loc := .preamble 2,
      pre := "为推进和规范在线诉讼活动，完善在线诉讼规则，依法保障当事人及其他诉讼参与人等诉讼主体的合法权利，确保公正高效审理案件，根据《中华人民共和国刑事诉讼法》", name := "《中华人民共和国民事诉讼法》",
      post := "《中华人民共和国行政诉讼法》等相关法律规定，结合人民法院工作实际，制定本规则。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b969375017b9bb46a9a0d4a.doc, loc := .preamble 2,
      pre := "为推进和规范在线诉讼活动，完善在线诉讼规则，依法保障当事人及其他诉讼参与人等诉讼主体的合法权利，确保公正高效审理案件，根据《中华人民共和国刑事诉讼法》《中华人民共和国民事诉讼法》", name := "《中华人民共和国行政诉讼法》",
      post := "等相关法律规定，结合人民法院工作实际，制定本规则。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96962b017b9bb009c50c6a.doc, loc := .preamble 2,
      pre := "为正确审理银行卡民事纠纷案件，保护当事人的合法权益，根据", name := "《中华人民共和国民法典》",
      post := "《中华人民共和国民事诉讼法》等规定，结合司法实践，制定本规定。",
      upper := LeanLawCn.CivilCode.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96962b017b9bb009c50c6a.doc, loc := .preamble 2,
      pre := "为正确审理银行卡民事纠纷案件，保护当事人的合法权益，根据《中华人民共和国民法典》", name := "《中华人民共和国民事诉讼法》",
      post := "等规定，结合司法实践，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96962b017b9bad853d0c51.doc, loc := .preamble 0,
      pre := "为服务和保障上海国际金融中心建设，进一步明确上海金融法院案件管辖的具体范围，根据", name := "《中华人民共和国民事诉讼法》",
      post := "《中华人民共和国行政诉讼法》《全国人民代表大会常务委员会关于设立上海金融法院的决定》等规定，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_ff8081818a21dc13018b425303b7086d.doc },
   { lower := LeanLawCn.Corpus.JudicialInterpretation.D_ff8081817b96962b017b9bad853d0c51.doc, loc := .preamble 0,
      pre := "为服务和保障上海国际金融中心建设，进一步明确上海金融法院案件管辖的具体范围，根据《中华人民共和国民事诉讼法》", name := "《中华人民共和国行政诉讼法》",
      post := "《全国人民代表大会常务委员会关于设立上海金融法院的决定》等规定，制定本规定。",
      upper := LeanLawCn.Corpus.Law.D_2c909fdd678bf17901678bf858550a0f.doc }]

/-- 每一处依据的写法都出自本文件那一款原文。 -/
theorem quoted : bases.all Basis.quoted = true := by decide +kernel

/-- 依据的位阶都不低于本文件。 -/
theorem not_lower : bases.all (fun b => b.higher || b.same) = true := by decide +kernel

end LeanLawCn.Hierarchy.Part15
