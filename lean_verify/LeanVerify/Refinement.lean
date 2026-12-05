import LeanVerify.Correctness
namespace LeanVerify
def bioid_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bioid_runMint bioid_runInit 2 (2 * bioid_runUnitCostWei)).isSome = true := by decide
example : bioid_runMint { bioid_runInit with locked := 2 } 1 bioid_runUnitCostWei = none := by decide
example : bioid_runAcceptOwner bioid_runInit 0 = none := by decide
end LeanVerify
