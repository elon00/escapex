-- Grounded in escapex (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def escapexUnitCostWei : Nat := 100000
def escapexMaxCap : Nat := 10000
def escapexDecimals : Nat := 18
inductive EscapexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
