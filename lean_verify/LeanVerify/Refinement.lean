import LeanVerify.Correctness
namespace LeanVerify
def anonidInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (anonidMint anonidInit 2 (2 * anonidUnitCostWei)).isSome = true := by decide
example : anonidMint { anonidInit with locked := 2 } 1 anonidUnitCostWei = none := by decide
example : anonidAcceptOwner anonidInit 0 = none := by decide
end LeanVerify
