-- Grounded in spokex-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def spokex_runUnitCostWei : Nat := 100000
def spokex_runMaxCap : Nat := 10000
def spokex_runDecimals : Nat := 18
inductive SpokexRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
