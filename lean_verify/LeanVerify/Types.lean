-- Grounded in rlvault-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rlvault_lensUnitCostWei : Nat := 100000
def rlvault_lensMaxCap : Nat := 10000
def rlvault_lensDecimals : Nat := 18
inductive RlvaultLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
