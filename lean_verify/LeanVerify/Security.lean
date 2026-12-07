import LeanVerify.Invariants
namespace LeanVerify
theorem otter_fluid_liquidity_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : otter_fluid_liquidityMint st amt val = none := by
  simp [otter_fluid_liquidityMint, hLock]

theorem otter_fluid_liquidity_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * otter_fluid_liquidityUnitCostWei) : otter_fluid_liquidityMint st amt val = none := by
  unfold otter_fluid_liquidityMint
  simp [Nat.not_le_of_lt hUnder]

theorem otter_fluid_liquidity_zero_owner_rejected (st : ContractState) :
    otter_fluid_liquidityAcceptOwner st 0 = none := by
  simp [otter_fluid_liquidityAcceptOwner]
end LeanVerify
