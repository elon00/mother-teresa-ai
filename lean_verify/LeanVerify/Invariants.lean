import LeanVerify.Transitions
namespace LeanVerify
def mother_teresa_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mother_teresa_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
