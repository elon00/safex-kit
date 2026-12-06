import LeanVerify.Correctness
namespace LeanVerify
def safex_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (safex_kitMint safex_kitInit 2 (2 * safex_kitUnitCostWei)).isSome = true := by decide
example : safex_kitMint { safex_kitInit with locked := 2 } 1 safex_kitUnitCostWei = none := by decide
example : safex_kitAcceptOwner safex_kitInit 0 = none := by decide
end LeanVerify
