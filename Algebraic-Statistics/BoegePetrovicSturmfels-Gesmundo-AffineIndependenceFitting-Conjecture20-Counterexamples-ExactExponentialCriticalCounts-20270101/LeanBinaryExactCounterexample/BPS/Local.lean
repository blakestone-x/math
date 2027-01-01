import BPS.Minima
namespace BPS

theorem strict_minima_in_halfspaces :
    (∀p : ℝ×ℝ×ℝ,0<p.1 → p≠(r,r,r) → dist3 (r,r,r)<dist3 p) ∧
    (∀p : ℝ×ℝ×ℝ,p.1<0 → p≠(-r,-r,-r) → dist3 (-r,-r,-r)<dist3 p) := by
  have hplus : ∀s,dist3 (r,r,r)≤dist3 s := (exact_global_minimizers _).2 (Or.inl rfl)
  have hminus : ∀s,dist3 (-r,-r,-r)≤dist3 s := (exact_global_minimizers _).2 (Or.inr rfl)
  constructor
  · intro p hp hn
    by_contra! H
    have hm : ∀s,dist3 p≤dist3 s := fun s=>H.trans (hplus s)
    rcases (exact_global_minimizers _).1 hm with he|he
    · exact hn he
    · have h := congrArg Prod.fst he
      change p.1= -r at h
      linarith [r_pos]
  · intro p hp hn
    by_contra! H
    have hm : ∀s,dist3 p≤dist3 s := fun s=>H.trans (hminus s)
    rcases (exact_global_minimizers _).1 hm with he|he
    · have h := congrArg Prod.fst he
      change p.1=r at h
      linarith [r_pos]
    · exact hn he

theorem origin_strict_saddle_paths (s : ℝ) (hs : 0<s) (hsmall : s≤1/8) :
    distance s s s<distance 0 0 0 ∧ distance 0 0 0<distance s (-s) 0 := by
  have h1 := distance_formula s s s
  have h2 := distance_formula s (-s) 0
  have h0 := distance_formula 0 0 0
  have hs2 : s^2≤1/64 := by nlinarith [mul_nonneg (sub_nonneg.mpr hsmall) (show 0≤1/8+s by linarith)]
  have hs4 : s^4≤1/4096 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hs2) (show 0≤1/64+s^2 by positivity)]
  have hfac : 3*s^2+s^4-3/8<0 := by linarith
  have hneg : s^2*(3*s^2+s^4-3/8)<0 := mul_neg_of_pos_of_neg (sq_pos_of_pos hs) hfac
  have hpos : 0<s^2*(25/8+s^2) := mul_pos (sq_pos_of_pos hs) (by positivity)
  unfold reduced q at h1 h2 h0
  constructor <;> nlinarith
end BPS

#print axioms BPS.strict_minima_in_halfspaces
#print axioms BPS.origin_strict_saddle_paths
