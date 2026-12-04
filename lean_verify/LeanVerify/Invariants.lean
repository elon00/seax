import LeanVerify.Transitions
namespace LeanVerify
def seaxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= seaxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
