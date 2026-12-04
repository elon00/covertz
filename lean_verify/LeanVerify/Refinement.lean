import LeanVerify.Correctness
namespace LeanVerify
def covertzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (covertzMint covertzInit 2 (2 * covertzUnitCostWei)).isSome = true := by decide
example : covertzMint { covertzInit with locked := 2 } 1 covertzUnitCostWei = none := by decide
example : covertzAcceptOwner covertzInit 0 = none := by decide
end LeanVerify
