import LeanVerify.Invariants
namespace LeanVerify
theorem kopek_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : kopekMint st amt val = none := by
  simp [kopekMint, hLock]

theorem kopek_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * kopekUnitCostWei) : kopekMint st amt val = none := by
  unfold kopekMint
  simp [Nat.not_le_of_lt hUnder]

theorem kopek_zero_owner_rejected (st : ContractState) :
    kopekAcceptOwner st 0 = none := by
  simp [kopekAcceptOwner]
end LeanVerify
