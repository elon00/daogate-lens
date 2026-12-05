import LeanVerify.Transitions
namespace LeanVerify
def daogate_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= daogate_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
