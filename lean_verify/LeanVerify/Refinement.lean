import LeanVerify.Correctness
namespace LeanVerify
def lovelace_analytical_logicInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lovelace_analytical_logicMint lovelace_analytical_logicInit 2 (2 * lovelace_analytical_logicUnitCostWei)).isSome = true := by decide
example : lovelace_analytical_logicMint { lovelace_analytical_logicInit with locked := 2 } 1 lovelace_analytical_logicUnitCostWei = none := by decide
example : lovelace_analytical_logicAcceptOwner lovelace_analytical_logicInit 0 = none := by decide
end LeanVerify
