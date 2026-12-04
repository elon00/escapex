import LeanVerify.Transitions
namespace LeanVerify
def escapexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= escapexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
