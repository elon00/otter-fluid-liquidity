import LeanVerify.Transitions
namespace LeanVerify
def otter_fluid_liquiditySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= otter_fluid_liquidityMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
