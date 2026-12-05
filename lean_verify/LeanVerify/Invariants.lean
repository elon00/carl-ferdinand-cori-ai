import LeanVerify.Transitions
namespace LeanVerify
def carl_ferdinand_cori_aiCurvePrice (supply : Nat) : Nat :=
  carl_ferdinand_cori_aiInitialPrice + carl_ferdinand_cori_aiSlope * supply
end LeanVerify
