import LeanVerify.Correctness
namespace LeanVerify
def spokex_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (spokex_runMint spokex_runInit 2 (2 * spokex_runUnitCostWei)).isSome = true := by decide
example : spokex_runMint { spokex_runInit with locked := 2 } 1 spokex_runUnitCostWei = none := by decide
example : spokex_runAcceptOwner spokex_runInit 0 = none := by decide
end LeanVerify
