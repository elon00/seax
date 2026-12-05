-- Grounded in seax (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def seaxUnitCostWei : Nat := 1
def seaxMaxCap : Nat := 10000
def seaxDecimals : Nat := 9
inductive SeaxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
