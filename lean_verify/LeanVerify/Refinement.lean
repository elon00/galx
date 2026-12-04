import LeanVerify.Correctness
namespace LeanVerify
def galxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (galxMint galxInit 2 (2 * galxUnitCostWei)).isSome = true := by decide
example : galxMint { galxInit with locked := 2 } 1 galxUnitCostWei = none := by decide
example : galxAcceptOwner galxInit 0 = none := by decide
end LeanVerify
