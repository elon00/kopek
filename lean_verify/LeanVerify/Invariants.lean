import LeanVerify.Transitions
namespace LeanVerify
def kopekSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= kopekMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
