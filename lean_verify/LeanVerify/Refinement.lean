import LeanVerify.Correctness
namespace LeanVerify
def seaxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (seaxMint seaxInit 2 (2 * seaxUnitCostWei)).isSome = true := by decide
example : seaxMint { seaxInit with locked := 2 } 1 seaxUnitCostWei = none := by decide
example : seaxAcceptOwner seaxInit 0 = none := by decide
end LeanVerify
