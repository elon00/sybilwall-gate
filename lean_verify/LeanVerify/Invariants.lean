import LeanVerify.Transitions
namespace LeanVerify
def sybilwall_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sybilwall_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
