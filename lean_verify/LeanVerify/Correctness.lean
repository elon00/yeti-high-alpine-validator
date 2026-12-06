import LeanVerify.Security
namespace LeanVerify
theorem yeti_high_alpine_validator_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : yeti_high_alpine_validatorMint st amt val = some st') :
    st'.totalSupply <= yeti_high_alpine_validatorMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold yeti_high_alpine_validatorMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem yeti_high_alpine_validator_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : yeti_high_alpine_validatorMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold yeti_high_alpine_validatorMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
