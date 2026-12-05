import LeanVerify.Correctness
namespace LeanVerify
def hyperlink_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hyperlink_lensMint hyperlink_lensInit 2 (2 * hyperlink_lensUnitCostWei)).isSome = true := by decide
example : hyperlink_lensMint { hyperlink_lensInit with locked := 2 } 1 hyperlink_lensUnitCostWei = none := by decide
example : hyperlink_lensAcceptOwner hyperlink_lensInit 0 = none := by decide
end LeanVerify
