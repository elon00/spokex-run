import LeanVerify.Invariants
namespace LeanVerify
theorem spokex_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : spokex_runMint st amt val = none := by
  simp [spokex_runMint, hLock]

theorem spokex_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * spokex_runUnitCostWei) : spokex_runMint st amt val = none := by
  unfold spokex_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem spokex_run_zero_owner_rejected (st : ContractState) :
    spokex_runAcceptOwner st 0 = none := by
  simp [spokex_runAcceptOwner]
end LeanVerify
