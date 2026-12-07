import LeanVerify.Correctness
namespace LeanVerify
def turing_halting_oracleInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (turing_halting_oracleMint turing_halting_oracleInit 2 (2 * turing_halting_oracleUnitCostWei)).isSome = true := by decide
example : turing_halting_oracleMint { turing_halting_oracleInit with locked := 2 } 1 turing_halting_oracleUnitCostWei = none := by decide
example : turing_halting_oracleAcceptOwner turing_halting_oracleInit 0 = none := by decide
end LeanVerify
