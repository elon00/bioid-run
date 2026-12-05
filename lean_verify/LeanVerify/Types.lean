-- Grounded in bioid-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bioid_runUnitCostWei : Nat := 100000
def bioid_runMaxCap : Nat := 10000
def bioid_runDecimals : Nat := 18
inductive BioidRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
