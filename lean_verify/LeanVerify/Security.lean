import LeanVerify.Invariants
namespace LeanVerify
theorem linkx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : linkxMint st amt val = none := by
  simp [linkxMint, hLock]

theorem linkx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * linkxUnitCostWei) : linkxMint st amt val = none := by
  unfold linkxMint
  simp [Nat.not_le_of_lt hUnder]

theorem linkx_zero_owner_rejected (st : ContractState) :
    linkxAcceptOwner st 0 = none := by
  simp [linkxAcceptOwner]
end LeanVerify
