import LeanVerify.State
namespace LeanVerify
def moray_eel_crevice_storageMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * moray_eel_crevice_storageUnitCostWei then none
  else if st.totalSupply + amount > moray_eel_crevice_storageMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def moray_eel_crevice_storageAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
