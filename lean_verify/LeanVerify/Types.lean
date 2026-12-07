-- Grounded in otter-fluid-liquidity (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def otter_fluid_liquidityUnitCostWei : Nat := 100000
def otter_fluid_liquidityMaxCap : Nat := 10000
def otter_fluid_liquidityDecimals : Nat := 18
inductive OtterFluidLiquidityErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
