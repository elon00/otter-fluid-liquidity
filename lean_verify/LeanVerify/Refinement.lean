import LeanVerify.Correctness
namespace LeanVerify
def otter_fluid_liquidityInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (otter_fluid_liquidityMint otter_fluid_liquidityInit 2 (2 * otter_fluid_liquidityUnitCostWei)).isSome = true := by decide
example : otter_fluid_liquidityMint { otter_fluid_liquidityInit with locked := 2 } 1 otter_fluid_liquidityUnitCostWei = none := by decide
example : otter_fluid_liquidityAcceptOwner otter_fluid_liquidityInit 0 = none := by decide
end LeanVerify
