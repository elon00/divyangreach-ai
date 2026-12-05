import LeanVerify.Invariants
namespace LeanVerify
theorem divyangreach_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : divyangreach_aiExecute st n c sig = none := by
  simp [divyangreach_aiExecute, hP]

theorem divyangreach_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    divyangreach_aiExecute st n c false = none := by
  simp [divyangreach_aiExecute]

theorem divyangreach_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : divyangreach_aiExecute st n c sig = none := by
  unfold divyangreach_aiExecute
  rw [hSeen]
  simp
end LeanVerify
