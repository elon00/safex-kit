import LeanVerify.Transitions
namespace LeanVerify
def safex_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= safex_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
