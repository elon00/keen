import LeanVerify.Correctness
namespace LeanVerify
def keenInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (keenMint keenInit 2 (2 * keenUnitCostWei)).isSome = true := by decide
example : keenMint { keenInit with locked := 2 } 1 keenUnitCostWei = none := by decide
example : keenAcceptOwner keenInit 0 = none := by decide
end LeanVerify
