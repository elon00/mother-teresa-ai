import LeanVerify.Invariants
namespace LeanVerify
theorem mother_teresa_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mother_teresa_aiMint st amt val = none := by
  simp [mother_teresa_aiMint, hLock]

theorem mother_teresa_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mother_teresa_aiUnitCostWei) : mother_teresa_aiMint st amt val = none := by
  unfold mother_teresa_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem mother_teresa_ai_zero_owner_rejected (st : ContractState) :
    mother_teresa_aiAcceptOwner st 0 = none := by
  simp [mother_teresa_aiAcceptOwner]
end LeanVerify
