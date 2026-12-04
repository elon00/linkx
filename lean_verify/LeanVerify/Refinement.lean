import LeanVerify.Correctness
namespace LeanVerify
def linkxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (linkxMint linkxInit 2 (2 * linkxUnitCostWei)).isSome = true := by decide
example : linkxMint { linkxInit with locked := 2 } 1 linkxUnitCostWei = none := by decide
example : linkxAcceptOwner linkxInit 0 = none := by decide
end LeanVerify
