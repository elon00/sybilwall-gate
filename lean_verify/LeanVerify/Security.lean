import LeanVerify.Invariants
namespace LeanVerify
theorem sybilwall_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sybilwall_gateMint st amt val = none := by
  simp [sybilwall_gateMint, hLock]

theorem sybilwall_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sybilwall_gateUnitCostWei) : sybilwall_gateMint st amt val = none := by
  unfold sybilwall_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem sybilwall_gate_zero_owner_rejected (st : ContractState) :
    sybilwall_gateAcceptOwner st 0 = none := by
  simp [sybilwall_gateAcceptOwner]
end LeanVerify
