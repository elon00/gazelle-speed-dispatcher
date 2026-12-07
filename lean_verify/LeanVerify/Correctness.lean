import LeanVerify.Security
namespace LeanVerify
theorem gazelle_speed_dispatcher_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : gazelle_speed_dispatcherMint st amt val = some st') :
    st'.totalSupply <= gazelle_speed_dispatcherMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold gazelle_speed_dispatcherMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem gazelle_speed_dispatcher_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : gazelle_speed_dispatcherMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold gazelle_speed_dispatcherMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
