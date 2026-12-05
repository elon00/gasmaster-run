import LeanVerify.Transitions
namespace LeanVerify
def gasmaster_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gasmaster_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
