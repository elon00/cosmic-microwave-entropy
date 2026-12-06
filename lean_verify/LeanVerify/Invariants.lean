import LeanVerify.Transitions
namespace LeanVerify
def cosmic_microwave_entropySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cosmic_microwave_entropyMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
