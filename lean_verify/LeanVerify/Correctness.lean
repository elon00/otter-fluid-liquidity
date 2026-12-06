import LeanVerify.Security
namespace LeanVerify
theorem otter_fluid_liquidity_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : otter_fluid_liquidityMint st amt val = some st') :
    st'.totalSupply <= otter_fluid_liquidityMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold otter_fluid_liquidityMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem otter_fluid_liquidity_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : otter_fluid_liquidityMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold otter_fluid_liquidityMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
