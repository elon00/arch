import LeanVerify.Transitions
namespace LeanVerify
def archSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= archMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
