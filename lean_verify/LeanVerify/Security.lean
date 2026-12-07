import LeanVerify.Invariants
namespace LeanVerify
theorem turing_halting_oracle_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : turing_halting_oracleMint st amt val = none := by
  simp [turing_halting_oracleMint, hLock]

theorem turing_halting_oracle_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * turing_halting_oracleUnitCostWei) : turing_halting_oracleMint st amt val = none := by
  unfold turing_halting_oracleMint
  simp [Nat.not_le_of_lt hUnder]

theorem turing_halting_oracle_zero_owner_rejected (st : ContractState) :
    turing_halting_oracleAcceptOwner st 0 = none := by
  simp [turing_halting_oracleAcceptOwner]
end LeanVerify
