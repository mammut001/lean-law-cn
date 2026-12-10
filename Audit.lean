-- 本文件由 tools/build.py 生成，请勿手改。
import LeanLawCn

/-!
# 审计

构建时打印每一条定理用到的公理。预期只出现 Lean 的标准公理（或者一个都没有），
不应出现 `sorryAx`（未完成的证明）或 `Lean.ofReduceBool`（用编译后的代码代替内核求值）。
-/

#print axioms LeanLawCn.CivilCode.skeleton_from_text
#print axioms LeanLawCn.CivilCode.numbering
#print axioms LeanLawCn.CivilCode.refsBook1General_unresolved
#print axioms LeanLawCn.CivilCode.refsBook1General_quoted
#print axioms LeanLawCn.CivilCode.refsBook2Property_unresolved
#print axioms LeanLawCn.CivilCode.refsBook2Property_quoted
#print axioms LeanLawCn.CivilCode.refsBook3Contract_unresolved
#print axioms LeanLawCn.CivilCode.refsBook3Contract_quoted
#print axioms LeanLawCn.CivilCode.refsBook4Personality_unresolved
#print axioms LeanLawCn.CivilCode.refsBook4Personality_quoted
#print axioms LeanLawCn.CivilCode.refsBook5Family_unresolved
#print axioms LeanLawCn.CivilCode.refsBook5Family_quoted
#print axioms LeanLawCn.CivilCode.refsBook6Succession_unresolved
#print axioms LeanLawCn.CivilCode.refsBook6Succession_quoted
#print axioms LeanLawCn.CivilCode.refsBook7Tort_unresolved
#print axioms LeanLawCn.CivilCode.refsBook7Tort_quoted
#print axioms LeanLawCn.LaborContractLaw.skeleton_from_text
#print axioms LeanLawCn.LaborContractLaw.numbering
#print axioms LeanLawCn.LaborContractLaw.refsAllArticles_unresolved
#print axioms LeanLawCn.LaborContractLaw.refsAllArticles_quoted
#print axioms LeanLawCn.Corpus.doc0_faults
#print axioms LeanLawCn.Corpus.doc1_faults
#print axioms LeanLawCn.Severance.text_47
#print axioms LeanLawCn.Severance.halfMonths_mono
#print axioms LeanLawCn.Severance.twiceSeverance_mono
#print axioms LeanLawCn.Severance.severance_cap
#print axioms LeanLawCn.Severance.severance_regular
#print axioms LeanLawCn.Succession.text_1127
#print axioms LeanLawCn.Succession.text_1129
#print axioms LeanLawCn.Succession.second_excluded
#print axioms LeanLawCn.Succession.second_inherits
#print axioms LeanLawCn.Succession.first_inherits
#print axioms LeanLawCn.Succession.renounced_not_inherit
