-- Grounded in anonid (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def anonidUnitCostWei : Nat := 100000
def anonidMaxCap : Nat := 10000
def anonidDecimals : Nat := 18
inductive AnonidErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
