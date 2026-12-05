import LeanVerify.Transitions
namespace LeanVerify
def perpex_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= perpex_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
