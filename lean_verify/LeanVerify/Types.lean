-- Grounded in compact-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def compact_gateUnitCostWei : Nat := 100000
def compact_gateMaxCap : Nat := 10000
def compact_gateDecimals : Nat := 18
inductive CompactGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
