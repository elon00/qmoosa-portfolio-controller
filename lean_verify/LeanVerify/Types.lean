-- Grounded in qmoosa-portfolio-controller (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, agents/multimodel_agent_orchestrator.py)
namespace LeanVerify
def qmoosa_portfolio_controllerUnitCostWei : Nat := 100000
def qmoosa_portfolio_controllerMaxCap : Nat := 10000
def qmoosa_portfolio_controllerDecimals : Nat := 18
inductive QmoosaPortfolioControllerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
