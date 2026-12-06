import LeanVerify.Invariants
namespace LeanVerify
theorem werner_heisenberg_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : werner_heisenberg_aiMint st amt val = none := by
  simp [werner_heisenberg_aiMint, hLock]

theorem werner_heisenberg_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * werner_heisenberg_aiUnitCostWei) : werner_heisenberg_aiMint st amt val = none := by
  unfold werner_heisenberg_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem werner_heisenberg_ai_zero_owner_rejected (st : ContractState) :
    werner_heisenberg_aiAcceptOwner st 0 = none := by
  simp [werner_heisenberg_aiAcceptOwner]
end LeanVerify
