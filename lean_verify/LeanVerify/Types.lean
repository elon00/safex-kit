-- Grounded in safex-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def safex_kitUnitCostWei : Nat := 100000
def safex_kitMaxCap : Nat := 10000
def safex_kitDecimals : Nat := 18
inductive SafexKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
