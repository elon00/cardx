import LeanVerify.Transitions
namespace LeanVerify
def cardxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cardxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
