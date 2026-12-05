-- Grounded in pulsar-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pulsar_kitUnitCostWei : Nat := 100000
def pulsar_kitMaxCap : Nat := 10000
def pulsar_kitDecimals : Nat := 18
inductive PulsarKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
