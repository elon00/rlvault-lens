import LeanVerify.Transitions
namespace LeanVerify
def rlvault_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rlvault_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
