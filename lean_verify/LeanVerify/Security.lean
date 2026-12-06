import LeanVerify.Invariants
namespace LeanVerify
theorem replix_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : replix_gateMint st amt val = none := by
  simp [replix_gateMint, hLock]

theorem replix_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * replix_gateUnitCostWei) : replix_gateMint st amt val = none := by
  unfold replix_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem replix_gate_zero_owner_rejected (st : ContractState) :
    replix_gateAcceptOwner st 0 = none := by
  simp [replix_gateAcceptOwner]
end LeanVerify
