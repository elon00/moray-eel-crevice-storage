import LeanVerify.Transitions
namespace LeanVerify
def moray_eel_crevice_storageSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= moray_eel_crevice_storageMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
