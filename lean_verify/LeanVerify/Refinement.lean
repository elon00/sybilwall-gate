import LeanVerify.Correctness
namespace LeanVerify
def sybilwall_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sybilwall_gateMint sybilwall_gateInit 2 (2 * sybilwall_gateUnitCostWei)).isSome = true := by decide
example : sybilwall_gateMint { sybilwall_gateInit with locked := 2 } 1 sybilwall_gateUnitCostWei = none := by decide
example : sybilwall_gateAcceptOwner sybilwall_gateInit 0 = none := by decide
end LeanVerify
