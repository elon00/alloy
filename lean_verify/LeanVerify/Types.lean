-- Grounded in alloy (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def alloyUnitCostWei : Nat := 1
def alloyMaxCap : Nat := 10000
def alloyDecimals : Nat := 9
inductive AlloyErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
