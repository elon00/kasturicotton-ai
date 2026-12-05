import LeanVerify.Invariants
namespace LeanVerify
theorem kasturicotton_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : kasturicotton_aiExecute st n c sig = none := by
  simp [kasturicotton_aiExecute, hP]

theorem kasturicotton_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    kasturicotton_aiExecute st n c false = none := by
  simp [kasturicotton_aiExecute]

theorem kasturicotton_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : kasturicotton_aiExecute st n c sig = none := by
  unfold kasturicotton_aiExecute
  rw [hSeen]
  simp
end LeanVerify
