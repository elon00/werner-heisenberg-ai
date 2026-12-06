import LeanVerify.Transitions
namespace LeanVerify
def werner_heisenberg_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= werner_heisenberg_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
