import LeanVerify.Correctness
namespace LeanVerify
def divyangreach_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (divyangreach_aiExecute divyangreach_aiInitNode 101 5 true).isSome = true := by decide
example : divyangreach_aiExecute divyangreach_aiInitNode 101 5 false = none := by decide
example : divyangreach_aiExecute { divyangreach_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
