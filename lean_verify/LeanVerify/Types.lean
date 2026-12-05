-- Grounded in daogate-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def daogate_lensUnitCostWei : Nat := 100000
def daogate_lensMaxCap : Nat := 10000
def daogate_lensDecimals : Nat := 18
inductive DaogateLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
