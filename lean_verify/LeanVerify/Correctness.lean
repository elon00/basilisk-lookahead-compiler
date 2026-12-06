import LeanVerify.Security
namespace LeanVerify
theorem basilisk_lookahead_compiler_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : basilisk_lookahead_compilerMint st amt val = some st') :
    st'.totalSupply <= basilisk_lookahead_compilerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold basilisk_lookahead_compilerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem basilisk_lookahead_compiler_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : basilisk_lookahead_compilerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold basilisk_lookahead_compilerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
