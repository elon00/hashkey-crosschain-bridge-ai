import LeanVerify.Correctness
namespace LeanVerify
def hashkey_crosschain_bridge_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hashkey_crosschain_bridge_aiMint hashkey_crosschain_bridge_aiInit 2 (2 * hashkey_crosschain_bridge_aiUnitCostWei)).isSome = true := by decide
example : hashkey_crosschain_bridge_aiMint { hashkey_crosschain_bridge_aiInit with locked := 2 } 1 hashkey_crosschain_bridge_aiUnitCostWei = none := by decide
example : hashkey_crosschain_bridge_aiAcceptOwner hashkey_crosschain_bridge_aiInit 0 = none := by decide
end LeanVerify
