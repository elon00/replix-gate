import LeanVerify.Correctness
namespace LeanVerify
def replix_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (replix_gateMint replix_gateInit 2 (2 * replix_gateUnitCostWei)).isSome = true := by decide
example : replix_gateMint { replix_gateInit with locked := 2 } 1 replix_gateUnitCostWei = none := by decide
example : replix_gateAcceptOwner replix_gateInit 0 = none := by decide
end LeanVerify
