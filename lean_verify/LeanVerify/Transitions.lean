import LeanVerify.State
namespace LeanVerify
def yeti_high_alpine_validatorMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * yeti_high_alpine_validatorUnitCostWei then none
  else if st.totalSupply + amount > yeti_high_alpine_validatorMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def yeti_high_alpine_validatorAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
