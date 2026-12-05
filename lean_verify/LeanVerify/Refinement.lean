import LeanVerify.Correctness
namespace LeanVerify
def auditcert_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (auditcert_runMint auditcert_runInit 2 (2 * auditcert_runUnitCostWei)).isSome = true := by decide
example : auditcert_runMint { auditcert_runInit with locked := 2 } 1 auditcert_runUnitCostWei = none := by decide
example : auditcert_runAcceptOwner auditcert_runInit 0 = none := by decide
end LeanVerify
