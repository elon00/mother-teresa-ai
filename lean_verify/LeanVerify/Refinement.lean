import LeanVerify.Correctness
namespace LeanVerify
def mother_teresa_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mother_teresa_aiMint mother_teresa_aiInit 2 (2 * mother_teresa_aiUnitCostWei)).isSome = true := by decide
example : mother_teresa_aiMint { mother_teresa_aiInit with locked := 2 } 1 mother_teresa_aiUnitCostWei = none := by decide
example : mother_teresa_aiAcceptOwner mother_teresa_aiInit 0 = none := by decide
end LeanVerify
