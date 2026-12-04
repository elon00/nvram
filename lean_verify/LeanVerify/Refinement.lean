import LeanVerify.Correctness
namespace LeanVerify
def nvramInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nvramMint nvramInit 2 (2 * nvramUnitCostWei)).isSome = true := by decide
example : nvramMint { nvramInit with locked := 2 } 1 nvramUnitCostWei = none := by decide
example : nvramAcceptOwner nvramInit 0 = none := by decide
end LeanVerify
