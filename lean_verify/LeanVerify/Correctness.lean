import LeanVerify.Security
namespace LeanVerify
theorem anonid_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : anonidMint st amt val = some st') :
    st'.totalSupply <= anonidMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold anonidMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem anonid_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : anonidMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold anonidMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
