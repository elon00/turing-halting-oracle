import LeanVerify.Transitions
namespace LeanVerify
def turing_halting_oracleSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= turing_halting_oracleMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
