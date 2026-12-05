import LeanVerify.Transitions
namespace LeanVerify
def kasturicotton_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= kasturicotton_aiQuotaCap
end LeanVerify
