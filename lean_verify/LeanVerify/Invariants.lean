import LeanVerify.Transitions
namespace LeanVerify
def alloySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= alloyMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
