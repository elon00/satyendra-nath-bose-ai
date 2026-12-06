import LeanVerify.Correctness
namespace LeanVerify
def satyendra_nath_bose_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (satyendra_nath_bose_aiDisburse satyendra_nath_bose_aiInitReserve 7 200).isSome = true := by decide
example : satyendra_nath_bose_aiDisburse satyendra_nath_bose_aiInitReserve 9 200 = none := by decide
example : satyendra_nath_bose_aiDisburse satyendra_nath_bose_aiInitReserve 7 600 = none := by decide
end LeanVerify
