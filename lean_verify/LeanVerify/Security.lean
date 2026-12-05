import LeanVerify.Invariants
namespace LeanVerify
theorem bioid_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bioid_runMint st amt val = none := by
  simp [bioid_runMint, hLock]

theorem bioid_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bioid_runUnitCostWei) : bioid_runMint st amt val = none := by
  unfold bioid_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem bioid_run_zero_owner_rejected (st : ContractState) :
    bioid_runAcceptOwner st 0 = none := by
  simp [bioid_runAcceptOwner]
end LeanVerify
