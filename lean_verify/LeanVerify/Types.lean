-- Grounded in cosmic-microwave-entropy (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cosmic_microwave_entropyUnitCostWei : Nat := 100000
def cosmic_microwave_entropyMaxCap : Nat := 10000
def cosmic_microwave_entropyDecimals : Nat := 18
inductive CosmicMicrowaveEntropyErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
