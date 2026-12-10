-- 本文件由 tools/build.py 生成，请勿手改。

import LeanLawCn.Kernel

namespace LeanLawCn.CivilCode

/-! # 民法典 · 附则（第1259条至第1260条） -/

/-- 第1259条 -/
def a1259 : Article :=
  { num := 1259, path := "附则 / ",
    paras := [
    ⟨"民法所称的“以上”、“以下”、“以内”、“届满”，包括本数；所称的“不满”、“超过”、“以外”，不包括本数。", []⟩] }

/-- 第1260条 -/
def a1260 : Article :=
  { num := 1260, path := "附则 / ",
    paras := [
    ⟨"本法自2021年1月1日起施行。《中华人民共和国婚姻法》、《中华人民共和国继承法》、《中华人民共和国民法通则》、《中华人民共和国收养法》、《中华人民共和国担保法》、《中华人民共和国合同法》、《中华人民共和国物权法》、《中华人民共和国侵权责任法》、《中华人民共和国民法总则》同时废止。", []⟩] }

/-- 附则的全部条文 -/
def supplementary : List Article :=
  [a1259, a1260]

end LeanLawCn.CivilCode
