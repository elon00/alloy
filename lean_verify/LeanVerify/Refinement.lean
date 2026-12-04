import LeanVerify.Correctness
namespace LeanVerify
def alloyInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (alloyMint alloyInit 2 (2 * alloyUnitCostWei)).isSome = true := by decide
example : alloyMint { alloyInit with locked := 2 } 1 alloyUnitCostWei = none := by decide
example : alloyAcceptOwner alloyInit 0 = none := by decide
end LeanVerify
