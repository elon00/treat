import LeanVerify.Invariants
namespace LeanVerify
theorem treat_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : treatMint st amt val = none := by
  simp [treatMint, hLock]

theorem treat_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * treatUnitCostWei) : treatMint st amt val = none := by
  unfold treatMint
  simp [Nat.not_le_of_lt hUnder]

theorem treat_zero_owner_rejected (st : ContractState) :
    treatAcceptOwner st 0 = none := by
  simp [treatAcceptOwner]
end LeanVerify
