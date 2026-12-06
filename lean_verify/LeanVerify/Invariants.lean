import LeanVerify.Transitions
namespace LeanVerify
def yeti_high_alpine_validatorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= yeti_high_alpine_validatorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
