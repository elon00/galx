import LeanVerify.Transitions
namespace LeanVerify
def galxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= galxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
