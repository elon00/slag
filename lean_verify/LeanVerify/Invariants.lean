import LeanVerify.Transitions
namespace LeanVerify
def slagSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= slagMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
