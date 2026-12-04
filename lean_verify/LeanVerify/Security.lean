import LeanVerify.Invariants
namespace LeanVerify
theorem cardx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cardxMint st amt val = none := by
  simp [cardxMint, hLock]

theorem cardx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cardxUnitCostWei) : cardxMint st amt val = none := by
  unfold cardxMint
  simp [Nat.not_le_of_lt hUnder]

theorem cardx_zero_owner_rejected (st : ContractState) :
    cardxAcceptOwner st 0 = none := by
  simp [cardxAcceptOwner]
end LeanVerify
