-- Grounded in gazelle-speed-dispatcher (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def gazelle_speed_dispatcherUnitCostWei : Nat := 100000
def gazelle_speed_dispatcherMaxCap : Nat := 10000
def gazelle_speed_dispatcherDecimals : Nat := 18
inductive GazelleSpeedDispatcherErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
