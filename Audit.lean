import LeanLawCn

/-!
# 审计

构建时打印主要定理用到的公理。预期只出现 Lean 的标准公理（或者一个都没有），
不应出现 `sorryAx`（未完成的证明）或 `Lean.ofReduceBool`（用编译后的代码代替内核求值）。
-/

#print axioms LeanLawCn.CivilCode.numbering
#print axioms LeanLawCn.CivilCode.shapes_from_text
#print axioms LeanLawCn.CivilCode.refsBook1General_resolve
#print axioms LeanLawCn.CivilCode.refsBook3Contract_resolve
#print axioms LeanLawCn.Corpus.doc0_faults
#print axioms LeanLawCn.Severance.severance_cap
#print axioms LeanLawCn.Severance.twiceSeverance_mono
#print axioms LeanLawCn.Succession.second_excluded
#print axioms LeanLawCn.Succession.second_inherits
