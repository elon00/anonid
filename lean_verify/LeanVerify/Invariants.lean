import LeanVerify.Transitions
namespace LeanVerify
def anonidSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= anonidMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
