import LeanVerify.Transitions
namespace LeanVerify
def nvramSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nvramMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
