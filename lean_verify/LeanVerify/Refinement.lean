import LeanVerify.Correctness
namespace LeanVerify
def gasmaster_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gasmaster_runMint gasmaster_runInit 2 (2 * gasmaster_runUnitCostWei)).isSome = true := by decide
example : gasmaster_runMint { gasmaster_runInit with locked := 2 } 1 gasmaster_runUnitCostWei = none := by decide
example : gasmaster_runAcceptOwner gasmaster_runInit 0 = none := by decide
end LeanVerify
