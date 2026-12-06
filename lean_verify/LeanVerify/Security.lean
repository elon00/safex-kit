import LeanVerify.Invariants
namespace LeanVerify
theorem safex_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : safex_kitMint st amt val = none := by
  simp [safex_kitMint, hLock]

theorem safex_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * safex_kitUnitCostWei) : safex_kitMint st amt val = none := by
  unfold safex_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem safex_kit_zero_owner_rejected (st : ContractState) :
    safex_kitAcceptOwner st 0 = none := by
  simp [safex_kitAcceptOwner]
end LeanVerify
