import LeanVerify.Transitions
namespace LeanVerify
def hashkey_crosschain_bridge_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hashkey_crosschain_bridge_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
