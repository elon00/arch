import LeanVerify.Correctness
namespace LeanVerify
def archInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (archMint archInit 2 (2 * archUnitCostWei)).isSome = true := by decide
example : archMint { archInit with locked := 2 } 1 archUnitCostWei = none := by decide
example : archAcceptOwner archInit 0 = none := by decide
end LeanVerify
