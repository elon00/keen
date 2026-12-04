import LeanVerify.Invariants
namespace LeanVerify
theorem keen_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : keenMint st amt val = none := by
  simp [keenMint, hLock]

theorem keen_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * keenUnitCostWei) : keenMint st amt val = none := by
  unfold keenMint
  simp [Nat.not_le_of_lt hUnder]

theorem keen_zero_owner_rejected (st : ContractState) :
    keenAcceptOwner st 0 = none := by
  simp [keenAcceptOwner]
end LeanVerify
