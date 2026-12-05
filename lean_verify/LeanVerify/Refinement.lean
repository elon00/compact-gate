import LeanVerify.Correctness
namespace LeanVerify
def compact_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (compact_gateMint compact_gateInit 2 (2 * compact_gateUnitCostWei)).isSome = true := by decide
example : compact_gateMint { compact_gateInit with locked := 2 } 1 compact_gateUnitCostWei = none := by decide
example : compact_gateAcceptOwner compact_gateInit 0 = none := by decide
end LeanVerify
