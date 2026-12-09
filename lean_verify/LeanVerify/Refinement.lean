import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_portfolio_controllerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_portfolio_controllerMint qmoosa_portfolio_controllerInit 2 (2 * qmoosa_portfolio_controllerUnitCostWei)).isSome = true := by decide
example : qmoosa_portfolio_controllerMint { qmoosa_portfolio_controllerInit with locked := 2 } 1 qmoosa_portfolio_controllerUnitCostWei = none := by decide
example : qmoosa_portfolio_controllerAcceptOwner qmoosa_portfolio_controllerInit 0 = none := by decide
end LeanVerify
