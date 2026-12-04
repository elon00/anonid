import LeanVerify.Invariants
namespace LeanVerify
theorem anonid_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : anonidMint st amt val = none := by
  simp [anonidMint, hLock]

theorem anonid_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * anonidUnitCostWei) : anonidMint st amt val = none := by
  unfold anonidMint
  simp [Nat.not_le_of_lt hUnder]

theorem anonid_zero_owner_rejected (st : ContractState) :
    anonidAcceptOwner st 0 = none := by
  simp [anonidAcceptOwner]
end LeanVerify
