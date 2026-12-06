import LeanVerify.Invariants
namespace LeanVerify
theorem satyendra_nath_bose_ai_curve_price_nonzero (supply : Nat) :
    satyendra_nath_bose_aiCurvePrice supply > 0 := by
  unfold satyendra_nath_bose_aiCurvePrice satyendra_nath_bose_aiInitialPrice
  omega

theorem satyendra_nath_bose_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : satyendra_nath_bose_aiDisburse st caller amt = none := by
  simp [satyendra_nath_bose_aiDisburse, hAuth]

theorem satyendra_nath_bose_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : satyendra_nath_bose_aiDisburse st caller amt = none := by
  unfold satyendra_nath_bose_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
