import LeanVerify.Transitions
namespace LeanVerify
def spokex_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= spokex_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
