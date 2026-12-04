import LeanVerify.Transitions
namespace LeanVerify
def covertzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= covertzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
