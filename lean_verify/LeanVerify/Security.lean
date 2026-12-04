import LeanVerify.Invariants
namespace LeanVerify
theorem escapex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : escapexMint st amt val = none := by
  simp [escapexMint, hLock]

theorem escapex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * escapexUnitCostWei) : escapexMint st amt val = none := by
  unfold escapexMint
  simp [Nat.not_le_of_lt hUnder]

theorem escapex_zero_owner_rejected (st : ContractState) :
    escapexAcceptOwner st 0 = none := by
  simp [escapexAcceptOwner]
end LeanVerify
