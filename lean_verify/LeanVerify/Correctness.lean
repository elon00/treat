import LeanVerify.Security
namespace LeanVerify
theorem treat_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : treatMint st amt val = some st') :
    st'.totalSupply <= treatMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold treatMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem treat_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : treatMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold treatMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
