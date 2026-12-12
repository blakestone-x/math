import NormalizedGKernel

/-! Calibration of the completed rank-one line on both needed test functions. -/
namespace WiesnerRankOne
open WiesnerAveraging WiesnerCompletion WiesnerConvolution WiesnerExponential
     WiesnerWeightedPower WiesnerNormalizedG
set_option maxHeartbeats 1000000
local notation "ev" => WSeries.evaluate

def line : WSeries 0 := WSeries.lineComplete 1

theorem evaluate_line (t : Int) : ev line t=Z2.ofInt (1+2*t) := by
  have h : line=WSeries.ofPolynomial [1,2] (by
    intro d
    rcases d with _|d
    · decide
    rcases d with _|d
    · decide
    · exact Int.dvd_zero _) := by
    apply WSeries.ext
    intro d
    rcases d with _|d
    · rfl
    rcases d with _|d
    · change Z2.mul (Z2.ofInt (modulus 1)) (Z2.ofInt 1)=Z2.ofInt 2
      rw [Z2.mul_ofInt]
      rfl
    · rfl
  rw [h,WSeries.evaluate_ofPolynomial]
  congr 1
  change 1+t*(2+t*0)=1+2*t
  grind only

theorem line_odd : WSeries.OddComplete line := by
  intro t
  change ev line (-1-t)=Z2.neg (ev line t)
  rw [evaluate_line,evaluate_line,← Z2.ofInt_neg]
  congr 1
  omega

theorem evaluate_average_line (t : Int) : ev (WSeries.averageAt line line_odd) t=ev line t := by
  apply Z2.mul_power_cancel 2
  rw [WSeries.evaluate_averageAt,evaluate_line,evaluate_line,evaluate_line,
    WiesnerReciprocalSums.ofInt_add,Z2.mul_ofInt]
  congr 1
  change (1+2*(2*t))+(1+2*(2*t+1))=4*(1+2*t)
  omega

theorem invLine_slope_odd : (WSeries.slopeComplete invLine).res 1=1 := by
  change
    ((WSeries.numeratorComplete invLine).coeff 1).res 4 / modulus 3 = 1
  change (WiesnerAveraging.coeff
    (averageNumerator (truncPoly (fun d=>(-2:Int)^d % modulus 4) 8)) 1 % modulus 4) / modulus 3 = 1
  decide

private theorem line_congr {x y : Z2} (h : x.res 1=y.res 1) (d : Nat) :
    ((WSeries.lineComplete x).coeff d).res (weight d+1)=
    ((WSeries.lineComplete y).coeff d).res (weight d+1) := by
  rcases d with _|d
  · exact h
  rcases d with _|d
  · change (Z2.mul (Z2.ofInt (modulus 1)) x).res (1+1)=
      (Z2.mul (Z2.ofInt (modulus 1)) y).res (1+1)
    rw [Z2.mul_power_res,Z2.mul_power_res,h]
  · rfl

/-- After normalized averaging, the reciprocal line differs from the linear
test function by an odd weighted series with one extra dyadic factor. -/
theorem reciprocal_rank_one :
    ∃ R : WSeries 1, WSeries.OddComplete R ∧ ∀ t,
      ev (WSeries.averageAt invLine invLine_odd) t=ev line t+ev R t := by
  let a := WSeries.averageComplete invLine invLine_odd
  have he (d : Nat) : (a.coeff d).res (weight d+1)=(line.coeff d).res (weight d+1) :=
    (WSeries.completed_rank_one invLine invLine_odd d).trans (line_congr invLine_slope_odd d)
  let R : WSeries 1 := ⟨(WSeries.sub 0 a line).coeff,fun d=>by
    change ((WSeries.sub 0 a line).coeff d).res (weight d+1)=0
    change (Z2.sub (a.coeff d) (line.coeff d)).res (weight d+1)=0
    rw [Z2.sub_res,he,Int.sub_self,Int.zero_emod]⟩
  have hR (t : Int) : ev R t=ev a t-ev line t := by
    have h0 : WSeries.toBase R = WSeries.sub 0 a line := WSeries.ext (fun _=>rfl)
    rw [← WSeries.evaluate_toBase R,h0,WSeries.evaluate_subRing]
  have haa (t : Int) : ev (WSeries.averageAt invLine invLine_odd) t=ev a t := by
    apply Z2.mul_power_cancel 2
    rw [WSeries.evaluate_averageAt,WSeries.evaluate_average_complete]
  refine ⟨R,?_,?_⟩
  · intro t
    have h1 := WSeries.average_complete_odd invLine invLine_odd t
    have h2 := line_odd t
    change ev a (-1-t)= -ev a t at h1
    change ev line (-1-t)= -ev line t at h2
    change ev R (-1-t)= -ev R t
    rw [hR,hR,h1,h2]
    grind only
  · intro t
    rw [haa,hR]
    grind only

#print axioms evaluate_average_line
#print axioms invLine_slope_odd
#print axioms reciprocal_rank_one

end WiesnerRankOne
