import LeanVerify.Correctness
namespace LeanVerify
def perpex_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (perpex_lensMint perpex_lensInit 2 (2 * perpex_lensUnitCostWei)).isSome = true := by decide
example : perpex_lensMint { perpex_lensInit with locked := 2 } 1 perpex_lensUnitCostWei = none := by decide
example : perpex_lensAcceptOwner perpex_lensInit 0 = none := by decide
end LeanVerify
