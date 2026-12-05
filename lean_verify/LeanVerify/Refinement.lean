import LeanVerify.Correctness
namespace LeanVerify
def thrustInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (thrustMint thrustInit 2 (2 * thrustUnitCostWei)).isSome = true := by decide
example : thrustMint { thrustInit with locked := 2 } 1 thrustUnitCostWei = none := by decide
example : thrustAcceptOwner thrustInit 0 = none := by decide
end LeanVerify
