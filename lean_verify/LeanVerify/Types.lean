-- Grounded in kopek (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def kopekUnitCostWei : Nat := 1
def kopekMaxCap : Nat := 10000
def kopekDecimals : Nat := 9
inductive KopekErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
