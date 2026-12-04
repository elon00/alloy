import LeanVerify.Invariants
namespace LeanVerify
theorem alloy_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : alloyMint st amt val = none := by
  simp [alloyMint, hLock]

theorem alloy_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * alloyUnitCostWei) : alloyMint st amt val = none := by
  unfold alloyMint
  simp [Nat.not_le_of_lt hUnder]

theorem alloy_zero_owner_rejected (st : ContractState) :
    alloyAcceptOwner st 0 = none := by
  simp [alloyAcceptOwner]
end LeanVerify
