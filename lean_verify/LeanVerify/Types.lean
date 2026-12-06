-- Grounded in sybilwall-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sybilwall_gateUnitCostWei : Nat := 100000
def sybilwall_gateMaxCap : Nat := 10000
def sybilwall_gateDecimals : Nat := 18
inductive SybilwallGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
