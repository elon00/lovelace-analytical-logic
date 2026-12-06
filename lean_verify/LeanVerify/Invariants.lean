import LeanVerify.Transitions
namespace LeanVerify
def lovelace_analytical_logicSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lovelace_analytical_logicMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
