import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_portfolio_controller_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_portfolio_controllerMint st amt val = none := by
  simp [qmoosa_portfolio_controllerMint, hLock]

theorem qmoosa_portfolio_controller_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_portfolio_controllerUnitCostWei) : qmoosa_portfolio_controllerMint st amt val = none := by
  unfold qmoosa_portfolio_controllerMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_portfolio_controller_zero_owner_rejected (st : ContractState) :
    qmoosa_portfolio_controllerAcceptOwner st 0 = none := by
  simp [qmoosa_portfolio_controllerAcceptOwner]
end LeanVerify
