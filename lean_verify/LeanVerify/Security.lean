import LeanVerify.Invariants
namespace LeanVerify
theorem gazelle_speed_dispatcher_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gazelle_speed_dispatcherMint st amt val = none := by
  simp [gazelle_speed_dispatcherMint, hLock]

theorem gazelle_speed_dispatcher_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gazelle_speed_dispatcherUnitCostWei) : gazelle_speed_dispatcherMint st amt val = none := by
  unfold gazelle_speed_dispatcherMint
  simp [Nat.not_le_of_lt hUnder]

theorem gazelle_speed_dispatcher_zero_owner_rejected (st : ContractState) :
    gazelle_speed_dispatcherAcceptOwner st 0 = none := by
  simp [gazelle_speed_dispatcherAcceptOwner]
end LeanVerify
