import LeanVerify.Transitions
namespace LeanVerify
def auditcert_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= auditcert_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
