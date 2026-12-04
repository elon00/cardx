-- Grounded in cardx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cardxUnitCostWei : Nat := 1
def cardxMaxCap : Nat := 10000
def cardxDecimals : Nat := 9
inductive CardxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
