-- Grounded in gasmaster-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gasmaster_runUnitCostWei : Nat := 100000
def gasmaster_runMaxCap : Nat := 10000
def gasmaster_runDecimals : Nat := 18
inductive GasmasterRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
