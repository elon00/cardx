import LeanVerify.Correctness
namespace LeanVerify
def cardxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cardxMint cardxInit 2 (2 * cardxUnitCostWei)).isSome = true := by decide
example : cardxMint { cardxInit with locked := 2 } 1 cardxUnitCostWei = none := by decide
example : cardxAcceptOwner cardxInit 0 = none := by decide
end LeanVerify
