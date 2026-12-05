import LeanVerify.Transitions
namespace LeanVerify
def bioid_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bioid_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
