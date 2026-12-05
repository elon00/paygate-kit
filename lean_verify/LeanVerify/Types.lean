-- Grounded in paygate-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def paygate_kitUnitCostWei : Nat := 100000
def paygate_kitMaxCap : Nat := 10000
def paygate_kitDecimals : Nat := 18
inductive PaygateKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
