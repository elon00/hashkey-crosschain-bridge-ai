-- Grounded in hashkey-crosschain-bridge-ai (contracts/HKBRIDGEProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hashkey_crosschain_bridge_aiUnitCostWei : Nat := 100000
def hashkey_crosschain_bridge_aiMaxCap : Nat := 10000
def hashkey_crosschain_bridge_aiDecimals : Nat := 9
inductive HashkeyCrosschainBridgeAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
