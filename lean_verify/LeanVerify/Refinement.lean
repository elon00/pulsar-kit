import LeanVerify.Correctness
namespace LeanVerify
def pulsar_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pulsar_kitMint pulsar_kitInit 2 (2 * pulsar_kitUnitCostWei)).isSome = true := by decide
example : pulsar_kitMint { pulsar_kitInit with locked := 2 } 1 pulsar_kitUnitCostWei = none := by decide
example : pulsar_kitAcceptOwner pulsar_kitInit 0 = none := by decide
end LeanVerify
