import LeanVerify.Invariants
namespace LeanVerify
theorem hyperlink_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hyperlink_lensMint st amt val = none := by
  simp [hyperlink_lensMint, hLock]

theorem hyperlink_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hyperlink_lensUnitCostWei) : hyperlink_lensMint st amt val = none := by
  unfold hyperlink_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem hyperlink_lens_zero_owner_rejected (st : ContractState) :
    hyperlink_lensAcceptOwner st 0 = none := by
  simp [hyperlink_lensAcceptOwner]
end LeanVerify
