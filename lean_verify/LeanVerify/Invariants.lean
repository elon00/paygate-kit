import LeanVerify.Transitions
namespace LeanVerify
def paygate_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= paygate_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
