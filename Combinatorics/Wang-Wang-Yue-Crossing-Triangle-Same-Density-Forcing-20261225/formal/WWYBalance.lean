module
public import WWYUnequalDiagonal
public import Mathlib.Tactic.LinearCombination

@[expose] public section
namespace WWY

noncomputable section

def splitweight (t : ℝ) : ℝ := (2*t^2+2*t-1)/3
def splitrow (t : ℝ) : ℝ := (1+3*(splitweight t)^2)/4

theorem splitrow_factor (t : ℝ) :
    splitrow t - hc t = (t-1)*P t/6 := by
  unfold splitrow splitweight hc P
  ring

theorem unsplitrow_factor (t : ℝ) :
    t^3 - hc t = (t-1)*N t/6 := by
  unfold hc N
  ring

theorem split_pair_mean (t : ℝ) : (1+splitweight t)/2 = C t := by
  unfold splitweight C
  ring

theorem crossweight_separation (t : ℝ) :
    (splitweight t)^2 - C t = (t-1)*(t+2)*(2*t+1)^2/9 := by
  unfold splitweight C
  ring

theorem admissible_lower (t : ℝ) (ht : 0 < t) (hh : 0 < splitweight t) :
    (9/25 : ℝ) ≤ t := by
  by_contra! h
  have hsub : 0 < (9/25 : ℝ)-t := sub_pos.mpr h
  have hprod : 0 ≤ ((9/25 : ℝ)-t)*((9/25 : ℝ)+t) := by positivity
  unfold splitweight at hh
  nlinarith

theorem alpha_from_balance (t α : ℝ) (hne : t ≠ 1) (hH : H t ≠ 0)
    (hbal : α*(splitrow t-hc t) = (1-α)*(t^3-hc t)) :
    α = N t / H t := by
  rw [splitrow_factor, unsplitrow_factor] at hbal
  have hx : (t-1)/6 * (α*P t-(1-α)*N t) = 0 := by
    linear_combination hbal
  have hfac : (t-1)/6 ≠ 0 := div_ne_zero (sub_ne_zero.mpr hne) (by norm_num)
  have hy : α*P t-(1-α)*N t=0 := (mul_eq_zero.mp hx).resolve_left hfac
  apply (eq_div_iff hH).2
  unfold H
  nlinarith

theorem edge_from_balance (t c α : ℝ) (hH : H t ≠ 0) (ha : α = N t / H t) :
    α^2 * ((1+splitweight t)/2) + (1-α)^2*t + 2*α*(1-α)*c = edge t c := by
  rw [split_pair_mean, ha]
  unfold edge B0 B1
  field_simp [hH]
  unfold H
  ring

theorem triangle_from_balance (t α : ℝ) (hH : H t ≠ 0) (ha : α = N t / H t) :
    α*hc t+(1-α)*t^3 = triangle t := by
  rw [ha]
  unfold triangle
  field_simp [hH]
  unfold H
  ring

-- The direct weighted-row algebra, without an assumed formula for α or an
-- assumed rational lower bound on t. A genuinely unequal diagonal split
-- cannot have the same edge-density-cubed and triangle integral.
theorem balanced_split_mismatch (t c α : ℝ) (ht : 0 < t) (hne : t ≠ 1)
    (hh : 0 < splitweight t) (hcpos : 0 < c) (hc2 : c^2 = C t)
    (hbal : α*(splitrow t-hc t) = (1-α)*(t^3-hc t)) :
    α*hc t+(1-α)*t^3 ≠
      (α^2*((1+splitweight t)/2)+(1-α)^2*t+2*α*(1-α)*c)^3 := by
  have hlow := admissible_lower t ht hh
  have hh' : 0 < 2*t^2+2*t-1 := by unfold splitweight at hh; linarith
  obtain ⟨_,_,hH,_,_,_⟩ := components_pos t hlow hh'
  have ha := alpha_from_balance t α hne hH.ne' hbal
  rw [edge_from_balance t c α hH.ne' ha, triangle_from_balance t α hH.ne' ha]
  exact unequal_diagonal_nonforcing t c hlow hh' hcpos hc2 hne

#print axioms splitrow_factor
#print axioms unsplitrow_factor
#print axioms split_pair_mean
#print axioms crossweight_separation
#print axioms admissible_lower
#print axioms alpha_from_balance
#print axioms edge_from_balance
#print axioms triangle_from_balance
#print axioms balanced_split_mismatch

end
end WWY
