import LeanVerify.Invariants
namespace LeanVerify
theorem gasmaster_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gasmaster_runMint st amt val = none := by
  simp [gasmaster_runMint, hLock]

theorem gasmaster_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gasmaster_runUnitCostWei) : gasmaster_runMint st amt val = none := by
  unfold gasmaster_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem gasmaster_run_zero_owner_rejected (st : ContractState) :
    gasmaster_runAcceptOwner st 0 = none := by
  simp [gasmaster_runAcceptOwner]
end LeanVerify
