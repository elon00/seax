import LeanVerify.Security
namespace LeanVerify
theorem seax_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : seaxMint st amt val = some st') :
    st'.totalSupply <= seaxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold seaxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem seax_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : seaxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold seaxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
