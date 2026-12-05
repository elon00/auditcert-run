import LeanVerify.Invariants
namespace LeanVerify
theorem auditcert_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : auditcert_runMint st amt val = none := by
  simp [auditcert_runMint, hLock]

theorem auditcert_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * auditcert_runUnitCostWei) : auditcert_runMint st amt val = none := by
  unfold auditcert_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem auditcert_run_zero_owner_rejected (st : ContractState) :
    auditcert_runAcceptOwner st 0 = none := by
  simp [auditcert_runAcceptOwner]
end LeanVerify
