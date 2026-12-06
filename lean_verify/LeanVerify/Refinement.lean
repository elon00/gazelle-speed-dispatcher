import LeanVerify.Correctness
namespace LeanVerify
def gazelle_speed_dispatcherInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gazelle_speed_dispatcherMint gazelle_speed_dispatcherInit 2 (2 * gazelle_speed_dispatcherUnitCostWei)).isSome = true := by decide
example : gazelle_speed_dispatcherMint { gazelle_speed_dispatcherInit with locked := 2 } 1 gazelle_speed_dispatcherUnitCostWei = none := by decide
example : gazelle_speed_dispatcherAcceptOwner gazelle_speed_dispatcherInit 0 = none := by decide
end LeanVerify
