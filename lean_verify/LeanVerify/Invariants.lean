import LeanVerify.Transitions
namespace LeanVerify
def divyangreach_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= divyangreach_aiQuotaCap
end LeanVerify
