import LeanVerify.Transitions
namespace LeanVerify
def swapxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= swapxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
