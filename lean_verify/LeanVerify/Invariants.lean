import LeanVerify.Transitions
namespace LeanVerify
def basilisk_lookahead_compilerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= basilisk_lookahead_compilerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
