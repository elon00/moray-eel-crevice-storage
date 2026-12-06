import LeanVerify.Invariants
namespace LeanVerify
theorem moray_eel_crevice_storage_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : moray_eel_crevice_storageMint st amt val = none := by
  simp [moray_eel_crevice_storageMint, hLock]

theorem moray_eel_crevice_storage_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * moray_eel_crevice_storageUnitCostWei) : moray_eel_crevice_storageMint st amt val = none := by
  unfold moray_eel_crevice_storageMint
  simp [Nat.not_le_of_lt hUnder]

theorem moray_eel_crevice_storage_zero_owner_rejected (st : ContractState) :
    moray_eel_crevice_storageAcceptOwner st 0 = none := by
  simp [moray_eel_crevice_storageAcceptOwner]
end LeanVerify
