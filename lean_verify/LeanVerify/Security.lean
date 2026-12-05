import LeanVerify.Invariants
namespace LeanVerify
theorem thrust_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : thrustMint st amt val = none := by
  simp [thrustMint, hLock]

theorem thrust_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * thrustUnitCostWei) : thrustMint st amt val = none := by
  unfold thrustMint
  simp [Nat.not_le_of_lt hUnder]

theorem thrust_zero_owner_rejected (st : ContractState) :
    thrustAcceptOwner st 0 = none := by
  simp [thrustAcceptOwner]
end LeanVerify
