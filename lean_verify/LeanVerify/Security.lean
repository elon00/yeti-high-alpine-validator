import LeanVerify.Invariants
namespace LeanVerify
theorem yeti_high_alpine_validator_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : yeti_high_alpine_validatorMint st amt val = none := by
  simp [yeti_high_alpine_validatorMint, hLock]

theorem yeti_high_alpine_validator_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * yeti_high_alpine_validatorUnitCostWei) : yeti_high_alpine_validatorMint st amt val = none := by
  unfold yeti_high_alpine_validatorMint
  simp [Nat.not_le_of_lt hUnder]

theorem yeti_high_alpine_validator_zero_owner_rejected (st : ContractState) :
    yeti_high_alpine_validatorAcceptOwner st 0 = none := by
  simp [yeti_high_alpine_validatorAcceptOwner]
end LeanVerify
