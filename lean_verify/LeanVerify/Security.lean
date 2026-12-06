import LeanVerify.Invariants
namespace LeanVerify
theorem rlvault_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rlvault_lensMint st amt val = none := by
  simp [rlvault_lensMint, hLock]

theorem rlvault_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rlvault_lensUnitCostWei) : rlvault_lensMint st amt val = none := by
  unfold rlvault_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem rlvault_lens_zero_owner_rejected (st : ContractState) :
    rlvault_lensAcceptOwner st 0 = none := by
  simp [rlvault_lensAcceptOwner]
end LeanVerify
