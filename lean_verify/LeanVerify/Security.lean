import LeanVerify.Invariants
namespace LeanVerify
theorem perpex_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : perpex_lensMint st amt val = none := by
  simp [perpex_lensMint, hLock]

theorem perpex_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * perpex_lensUnitCostWei) : perpex_lensMint st amt val = none := by
  unfold perpex_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem perpex_lens_zero_owner_rejected (st : ContractState) :
    perpex_lensAcceptOwner st 0 = none := by
  simp [perpex_lensAcceptOwner]
end LeanVerify
