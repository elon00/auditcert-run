-- Grounded in auditcert-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def auditcert_runUnitCostWei : Nat := 100000
def auditcert_runMaxCap : Nat := 10000
def auditcert_runDecimals : Nat := 18
inductive AuditcertRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
