import LeanVerify.Invariants
namespace LeanVerify
theorem pulsar_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pulsar_kitMint st amt val = none := by
  simp [pulsar_kitMint, hLock]

theorem pulsar_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pulsar_kitUnitCostWei) : pulsar_kitMint st amt val = none := by
  unfold pulsar_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem pulsar_kit_zero_owner_rejected (st : ContractState) :
    pulsar_kitAcceptOwner st 0 = none := by
  simp [pulsar_kitAcceptOwner]
end LeanVerify
