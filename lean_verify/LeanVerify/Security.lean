import LeanVerify.Invariants
namespace LeanVerify
theorem carl_ferdinand_cori_ai_curve_price_nonzero (supply : Nat) :
    carl_ferdinand_cori_aiCurvePrice supply > 0 := by
  unfold carl_ferdinand_cori_aiCurvePrice carl_ferdinand_cori_aiInitialPrice
  omega

theorem carl_ferdinand_cori_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : carl_ferdinand_cori_aiDisburse st caller amt = none := by
  simp [carl_ferdinand_cori_aiDisburse, hAuth]

theorem carl_ferdinand_cori_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : carl_ferdinand_cori_aiDisburse st caller amt = none := by
  unfold carl_ferdinand_cori_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
