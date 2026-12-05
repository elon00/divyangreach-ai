-- Grounded in divyangreach-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def divyangreach_aiQuotaCap : Nat := 10000
def divyangreach_aiEpochUnit : Nat := 100000
inductive DivyangreachAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
