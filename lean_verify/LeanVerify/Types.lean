-- Grounded in werner-heisenberg-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def werner_heisenberg_aiUnitCostWei : Nat := 1
def werner_heisenberg_aiMaxCap : Nat := 10000
def werner_heisenberg_aiDecimals : Nat := 9
inductive WernerHeisenbergAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
