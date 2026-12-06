-- Grounded in lovelace-analytical-logic (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lovelace_analytical_logicUnitCostWei : Nat := 100000
def lovelace_analytical_logicMaxCap : Nat := 10000
def lovelace_analytical_logicDecimals : Nat := 18
inductive LovelaceAnalyticalLogicErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
