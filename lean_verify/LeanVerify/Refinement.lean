import LeanVerify.Correctness
namespace LeanVerify
def slagInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (slagMint slagInit 2 (2 * slagUnitCostWei)).isSome = true := by decide
example : slagMint { slagInit with locked := 2 } 1 slagUnitCostWei = none := by decide
example : slagAcceptOwner slagInit 0 = none := by decide
end LeanVerify
