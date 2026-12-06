import LeanVerify.Correctness
namespace LeanVerify
def werner_heisenberg_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (werner_heisenberg_aiMint werner_heisenberg_aiInit 2 (2 * werner_heisenberg_aiUnitCostWei)).isSome = true := by decide
example : werner_heisenberg_aiMint { werner_heisenberg_aiInit with locked := 2 } 1 werner_heisenberg_aiUnitCostWei = none := by decide
example : werner_heisenberg_aiAcceptOwner werner_heisenberg_aiInit 0 = none := by decide
end LeanVerify
