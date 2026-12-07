import LeanVerify.Security
namespace LeanVerify
theorem cosmic_microwave_entropy_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : cosmic_microwave_entropyMint st amt val = some st') :
    st'.totalSupply <= cosmic_microwave_entropyMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold cosmic_microwave_entropyMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem cosmic_microwave_entropy_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : cosmic_microwave_entropyMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold cosmic_microwave_entropyMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
