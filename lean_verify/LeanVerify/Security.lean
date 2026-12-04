import LeanVerify.Invariants
namespace LeanVerify
theorem arch_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : archMint st amt val = none := by
  simp [archMint, hLock]

theorem arch_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * archUnitCostWei) : archMint st amt val = none := by
  unfold archMint
  simp [Nat.not_le_of_lt hUnder]

theorem arch_zero_owner_rejected (st : ContractState) :
    archAcceptOwner st 0 = none := by
  simp [archAcceptOwner]
end LeanVerify
