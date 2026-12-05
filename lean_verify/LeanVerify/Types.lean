-- Grounded in filterx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def filterx_lensUnitCostWei : Nat := 100000
def filterx_lensMaxCap : Nat := 10000
def filterx_lensDecimals : Nat := 18
inductive FilterxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
