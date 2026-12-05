import LeanVerify.Invariants
namespace LeanVerify
theorem filterx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : filterx_lensMint st amt val = none := by
  simp [filterx_lensMint, hLock]

theorem filterx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * filterx_lensUnitCostWei) : filterx_lensMint st amt val = none := by
  unfold filterx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem filterx_lens_zero_owner_rejected (st : ContractState) :
    filterx_lensAcceptOwner st 0 = none := by
  simp [filterx_lensAcceptOwner]
end LeanVerify
