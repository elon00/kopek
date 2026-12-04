import LeanVerify.Correctness
namespace LeanVerify
def kopekInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (kopekMint kopekInit 2 (2 * kopekUnitCostWei)).isSome = true := by decide
example : kopekMint { kopekInit with locked := 2 } 1 kopekUnitCostWei = none := by decide
example : kopekAcceptOwner kopekInit 0 = none := by decide
end LeanVerify
