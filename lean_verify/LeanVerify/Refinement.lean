import LeanVerify.Correctness
namespace LeanVerify
def treatInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (treatMint treatInit 2 (2 * treatUnitCostWei)).isSome = true := by decide
example : treatMint { treatInit with locked := 2 } 1 treatUnitCostWei = none := by decide
example : treatAcceptOwner treatInit 0 = none := by decide
end LeanVerify
