import LeanVerify.Invariants
namespace LeanVerify
theorem lovelace_analytical_logic_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lovelace_analytical_logicMint st amt val = none := by
  simp [lovelace_analytical_logicMint, hLock]

theorem lovelace_analytical_logic_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lovelace_analytical_logicUnitCostWei) : lovelace_analytical_logicMint st amt val = none := by
  unfold lovelace_analytical_logicMint
  simp [Nat.not_le_of_lt hUnder]

theorem lovelace_analytical_logic_zero_owner_rejected (st : ContractState) :
    lovelace_analytical_logicAcceptOwner st 0 = none := by
  simp [lovelace_analytical_logicAcceptOwner]
end LeanVerify
