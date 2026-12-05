-- Grounded in treat (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def treatUnitCostWei : Nat := 1
def treatMaxCap : Nat := 10000
def treatDecimals : Nat := 9
inductive TreatErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
