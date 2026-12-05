import LeanVerify.Invariants
namespace LeanVerify
theorem compact_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : compact_gateMint st amt val = none := by
  simp [compact_gateMint, hLock]

theorem compact_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * compact_gateUnitCostWei) : compact_gateMint st amt val = none := by
  unfold compact_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem compact_gate_zero_owner_rejected (st : ContractState) :
    compact_gateAcceptOwner st 0 = none := by
  simp [compact_gateAcceptOwner]
end LeanVerify
