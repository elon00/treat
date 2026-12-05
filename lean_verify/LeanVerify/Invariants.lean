import LeanVerify.Transitions
namespace LeanVerify
def treatSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= treatMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
