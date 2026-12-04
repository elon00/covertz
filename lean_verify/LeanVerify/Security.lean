import LeanVerify.Invariants
namespace LeanVerify
theorem covertz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : covertzMint st amt val = none := by
  simp [covertzMint, hLock]

theorem covertz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * covertzUnitCostWei) : covertzMint st amt val = none := by
  unfold covertzMint
  simp [Nat.not_le_of_lt hUnder]

theorem covertz_zero_owner_rejected (st : ContractState) :
    covertzAcceptOwner st 0 = none := by
  simp [covertzAcceptOwner]
end LeanVerify
