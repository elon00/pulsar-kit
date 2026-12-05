import LeanVerify.Transitions
namespace LeanVerify
def pulsar_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pulsar_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
