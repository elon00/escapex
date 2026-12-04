import LeanVerify.Correctness
namespace LeanVerify
def escapexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (escapexMint escapexInit 2 (2 * escapexUnitCostWei)).isSome = true := by decide
example : escapexMint { escapexInit with locked := 2 } 1 escapexUnitCostWei = none := by decide
example : escapexAcceptOwner escapexInit 0 = none := by decide
end LeanVerify
