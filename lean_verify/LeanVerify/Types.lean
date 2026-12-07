-- Grounded in moray-eel-crevice-storage (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def moray_eel_crevice_storageUnitCostWei : Nat := 100000
def moray_eel_crevice_storageMaxCap : Nat := 10000
def moray_eel_crevice_storageDecimals : Nat := 18
inductive MorayEelCreviceStorageErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
