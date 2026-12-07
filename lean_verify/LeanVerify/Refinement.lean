import LeanVerify.Correctness
namespace LeanVerify
def moray_eel_crevice_storageInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (moray_eel_crevice_storageMint moray_eel_crevice_storageInit 2 (2 * moray_eel_crevice_storageUnitCostWei)).isSome = true := by decide
example : moray_eel_crevice_storageMint { moray_eel_crevice_storageInit with locked := 2 } 1 moray_eel_crevice_storageUnitCostWei = none := by decide
example : moray_eel_crevice_storageAcceptOwner moray_eel_crevice_storageInit 0 = none := by decide
end LeanVerify
