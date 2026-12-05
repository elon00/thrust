import LeanVerify.Transitions
namespace LeanVerify
def thrustSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= thrustMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
