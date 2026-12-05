import LeanVerify.Invariants
namespace LeanVerify
theorem hashkey_crosschain_bridge_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hashkey_crosschain_bridge_aiMint st amt val = none := by
  simp [hashkey_crosschain_bridge_aiMint, hLock]

theorem hashkey_crosschain_bridge_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hashkey_crosschain_bridge_aiUnitCostWei) : hashkey_crosschain_bridge_aiMint st amt val = none := by
  unfold hashkey_crosschain_bridge_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem hashkey_crosschain_bridge_ai_zero_owner_rejected (st : ContractState) :
    hashkey_crosschain_bridge_aiAcceptOwner st 0 = none := by
  simp [hashkey_crosschain_bridge_aiAcceptOwner]
end LeanVerify
