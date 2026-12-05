import LeanVerify.Invariants
namespace LeanVerify
theorem seax_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : seaxMint st amt val = none := by
  simp [seaxMint, hLock]

theorem seax_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * seaxUnitCostWei) : seaxMint st amt val = none := by
  unfold seaxMint
  simp [Nat.not_le_of_lt hUnder]

theorem seax_zero_owner_rejected (st : ContractState) :
    seaxAcceptOwner st 0 = none := by
  simp [seaxAcceptOwner]
end LeanVerify
