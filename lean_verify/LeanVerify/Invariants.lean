import LeanVerify.Transitions
namespace LeanVerify
def hyperlink_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hyperlink_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
