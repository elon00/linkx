-- Grounded in linkx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def linkxUnitCostWei : Nat := 1
def linkxMaxCap : Nat := 10000
def linkxDecimals : Nat := 9
inductive LinkxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
