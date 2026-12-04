import LeanVerify.Transitions
namespace LeanVerify
def linkxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= linkxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
