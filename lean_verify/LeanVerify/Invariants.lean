import LeanVerify.Transitions
namespace LeanVerify
def compact_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= compact_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
