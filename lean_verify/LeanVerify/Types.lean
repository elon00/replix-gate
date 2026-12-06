-- Grounded in replix-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def replix_gateUnitCostWei : Nat := 100000
def replix_gateMaxCap : Nat := 10000
def replix_gateDecimals : Nat := 18
inductive ReplixGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
