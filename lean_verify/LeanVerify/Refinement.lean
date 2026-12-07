import LeanVerify.Correctness
namespace LeanVerify
def yeti_high_alpine_validatorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (yeti_high_alpine_validatorMint yeti_high_alpine_validatorInit 2 (2 * yeti_high_alpine_validatorUnitCostWei)).isSome = true := by decide
example : yeti_high_alpine_validatorMint { yeti_high_alpine_validatorInit with locked := 2 } 1 yeti_high_alpine_validatorUnitCostWei = none := by decide
example : yeti_high_alpine_validatorAcceptOwner yeti_high_alpine_validatorInit 0 = none := by decide
end LeanVerify
