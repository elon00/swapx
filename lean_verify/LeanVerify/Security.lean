import LeanVerify.Invariants
namespace LeanVerify
theorem swapx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : swapxMint st amt val = none := by
  simp [swapxMint, hLock]

theorem swapx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * swapxUnitCostWei) : swapxMint st amt val = none := by
  unfold swapxMint
  simp [Nat.not_le_of_lt hUnder]

theorem swapx_zero_owner_rejected (st : ContractState) :
    swapxAcceptOwner st 0 = none := by
  simp [swapxAcceptOwner]
end LeanVerify
