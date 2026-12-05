import LeanVerify.Invariants
namespace LeanVerify
theorem slag_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : slagMint st amt val = none := by
  simp [slagMint, hLock]

theorem slag_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * slagUnitCostWei) : slagMint st amt val = none := by
  unfold slagMint
  simp [Nat.not_le_of_lt hUnder]

theorem slag_zero_owner_rejected (st : ContractState) :
    slagAcceptOwner st 0 = none := by
  simp [slagAcceptOwner]
end LeanVerify
