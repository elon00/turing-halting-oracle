-- Grounded in turing-halting-oracle (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def turing_halting_oracleUnitCostWei : Nat := 100000
def turing_halting_oracleMaxCap : Nat := 10000
def turing_halting_oracleDecimals : Nat := 18
inductive TuringHaltingOracleErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
