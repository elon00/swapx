import LeanVerify.Correctness
namespace LeanVerify
def swapxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (swapxMint swapxInit 2 (2 * swapxUnitCostWei)).isSome = true := by decide
example : swapxMint { swapxInit with locked := 2 } 1 swapxUnitCostWei = none := by decide
example : swapxAcceptOwner swapxInit 0 = none := by decide
end LeanVerify
