-- Grounded in yeti-high-alpine-validator (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def yeti_high_alpine_validatorUnitCostWei : Nat := 100000
def yeti_high_alpine_validatorMaxCap : Nat := 10000
def yeti_high_alpine_validatorDecimals : Nat := 18
inductive YetiHighAlpineValidatorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
