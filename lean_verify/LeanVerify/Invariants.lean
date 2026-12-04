import LeanVerify.Transitions
namespace LeanVerify
def keenSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= keenMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
