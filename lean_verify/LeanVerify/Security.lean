import LeanVerify.Invariants
namespace LeanVerify
theorem daogate_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : daogate_lensMint st amt val = none := by
  simp [daogate_lensMint, hLock]

theorem daogate_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * daogate_lensUnitCostWei) : daogate_lensMint st amt val = none := by
  unfold daogate_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem daogate_lens_zero_owner_rejected (st : ContractState) :
    daogate_lensAcceptOwner st 0 = none := by
  simp [daogate_lensAcceptOwner]
end LeanVerify
