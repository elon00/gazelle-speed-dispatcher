import LeanVerify.Transitions
namespace LeanVerify
def gazelle_speed_dispatcherSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gazelle_speed_dispatcherMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
