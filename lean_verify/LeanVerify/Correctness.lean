import LeanVerify.Security
namespace LeanVerify
theorem linkx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : linkxMint st amt val = some st') :
    st'.totalSupply <= linkxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold linkxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem linkx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : linkxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold linkxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
