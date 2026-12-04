import LeanVerify.Invariants
namespace LeanVerify
theorem galx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : galxMint st amt val = none := by
  simp [galxMint, hLock]

theorem galx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * galxUnitCostWei) : galxMint st amt val = none := by
  unfold galxMint
  simp [Nat.not_le_of_lt hUnder]

theorem galx_zero_owner_rejected (st : ContractState) :
    galxAcceptOwner st 0 = none := by
  simp [galxAcceptOwner]
end LeanVerify
