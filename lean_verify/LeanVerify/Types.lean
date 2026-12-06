-- Grounded in mother-teresa-ai (contracts/LaunchpadToken.sol, src/main.rs, tests/reality_check_harness.py)
namespace LeanVerify
def mother_teresa_aiUnitCostWei : Nat := 1
def mother_teresa_aiMaxCap : Nat := 10000
def mother_teresa_aiDecimals : Nat := 9
inductive MotherTeresaAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
