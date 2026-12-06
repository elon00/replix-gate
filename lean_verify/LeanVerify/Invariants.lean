import LeanVerify.Transitions
namespace LeanVerify
def replix_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= replix_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
