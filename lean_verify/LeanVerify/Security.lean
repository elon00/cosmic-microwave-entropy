import LeanVerify.Invariants
namespace LeanVerify
theorem cosmic_microwave_entropy_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cosmic_microwave_entropyMint st amt val = none := by
  simp [cosmic_microwave_entropyMint, hLock]

theorem cosmic_microwave_entropy_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cosmic_microwave_entropyUnitCostWei) : cosmic_microwave_entropyMint st amt val = none := by
  unfold cosmic_microwave_entropyMint
  simp [Nat.not_le_of_lt hUnder]

theorem cosmic_microwave_entropy_zero_owner_rejected (st : ContractState) :
    cosmic_microwave_entropyAcceptOwner st 0 = none := by
  simp [cosmic_microwave_entropyAcceptOwner]
end LeanVerify
