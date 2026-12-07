import LeanVerify.Security
namespace LeanVerify
theorem moray_eel_crevice_storage_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : moray_eel_crevice_storageMint st amt val = some st') :
    st'.totalSupply <= moray_eel_crevice_storageMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold moray_eel_crevice_storageMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem moray_eel_crevice_storage_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : moray_eel_crevice_storageMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold moray_eel_crevice_storageMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
