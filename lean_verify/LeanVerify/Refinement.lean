import LeanVerify.Correctness
namespace LeanVerify
def filterx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (filterx_lensMint filterx_lensInit 2 (2 * filterx_lensUnitCostWei)).isSome = true := by decide
example : filterx_lensMint { filterx_lensInit with locked := 2 } 1 filterx_lensUnitCostWei = none := by decide
example : filterx_lensAcceptOwner filterx_lensInit 0 = none := by decide
end LeanVerify
