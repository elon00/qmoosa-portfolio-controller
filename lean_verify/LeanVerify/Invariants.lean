import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_portfolio_controllerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_portfolio_controllerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
