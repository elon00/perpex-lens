-- Grounded in perpex-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def perpex_lensUnitCostWei : Nat := 100000
def perpex_lensMaxCap : Nat := 10000
def perpex_lensDecimals : Nat := 18
inductive PerpexLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
