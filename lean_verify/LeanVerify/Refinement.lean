import LeanVerify.Correctness
namespace LeanVerify
def daogate_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (daogate_lensMint daogate_lensInit 2 (2 * daogate_lensUnitCostWei)).isSome = true := by decide
example : daogate_lensMint { daogate_lensInit with locked := 2 } 1 daogate_lensUnitCostWei = none := by decide
example : daogate_lensAcceptOwner daogate_lensInit 0 = none := by decide
end LeanVerify
