import LeanVerify.Correctness
namespace LeanVerify
def cosmic_microwave_entropyInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cosmic_microwave_entropyMint cosmic_microwave_entropyInit 2 (2 * cosmic_microwave_entropyUnitCostWei)).isSome = true := by decide
example : cosmic_microwave_entropyMint { cosmic_microwave_entropyInit with locked := 2 } 1 cosmic_microwave_entropyUnitCostWei = none := by decide
example : cosmic_microwave_entropyAcceptOwner cosmic_microwave_entropyInit 0 = none := by decide
end LeanVerify
