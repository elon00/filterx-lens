import LeanVerify.Transitions
namespace LeanVerify
def filterx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= filterx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
