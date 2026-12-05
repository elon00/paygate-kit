import LeanVerify.Invariants
namespace LeanVerify
theorem paygate_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : paygate_kitMint st amt val = none := by
  simp [paygate_kitMint, hLock]

theorem paygate_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * paygate_kitUnitCostWei) : paygate_kitMint st amt val = none := by
  unfold paygate_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem paygate_kit_zero_owner_rejected (st : ContractState) :
    paygate_kitAcceptOwner st 0 = none := by
  simp [paygate_kitAcceptOwner]
end LeanVerify
