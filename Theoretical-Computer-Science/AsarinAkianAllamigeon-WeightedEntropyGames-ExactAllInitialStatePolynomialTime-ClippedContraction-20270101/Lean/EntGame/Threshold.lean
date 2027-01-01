import EntGame.Certificates
open scoped BigOperators
namespace EntGame
noncomputable section
open Classical
variable {D T P : Type*} [Fintype D]
theorem log_margin {r e U : ℝ} (hr : 1<r) (he : 0<e) (he8 : e<1/8) (hU : r≤U) :
    e/(2*U) ≤ Real.log (r-e)-Real.log (r-3*e/2) := by
  have hp : 0<r-e := by linarith
  have hm : 0<r-3*e/2 := by linarith
  have hUp : 0<U := by linarith
  have h := Real.log_le_sub_one_of_pos (div_pos hm hp)
  rw [Real.log_div hm.ne' hp.ne'] at h
  have hrew : 1-(r-3*e/2)/(r-e)=e/(2*(r-e)) := by field_simp; ring
  have hd : e/(2*U)≤e/(2*(r-e)) :=
    div_le_div_of_nonneg_left he.le (by positivity) (by linarith)
  linarith
theorem source_margin {r e U R alpha : ℝ} (hr : 1<r) (he : 0<e) (he8 : e<1/8) (hU : r≤U)
    (ha : alpha*R≤e/(4*U)) :
    alpha*R≤Real.log (r-e)-Real.log (r-3*e/2) := by
  have hUp : 0<U := by linarith
  exact ha.trans ((div_le_div_of_nonneg_left he.le (by positivity) (by linarith : (2:ℝ)*U≤4*U)).trans
    (log_margin hr he he8 hU))
theorem fixed_point_barriers (g : Game D T P) {H : Finset D} {tau : T→P} {sigma : D→T}
    {h k : D→ℝ} {B R alpha lam lamPlus lamMinus : ℝ}
    (hB1 : 1≤B) (hR : R=4*B+4) (ha : 0<alpha) (ha1 : alpha≤1)
    (hlam : 0<lam) (hplus : lam≤lamPlus) (hminus : 0<lamMinus)
    (hmargin : alpha*R≤Real.log lam-Real.log lamMinus)
    (hh : ∀ i∈H,-B≤h i ∧ h i≤0) (hk : ∀ i∉H,-B≤k i ∧ k i≤0)
    (hC : HighCertificate g H tau h lamPlus) (lC : LowCertificate g H sigma k lamMinus)
    {x : D→ℝ} (hfix : clipped g R alpha (Real.log lam) x=x) :
    (∀ i∈H,-B≤x i) ∧ (∀ i∉H,x i≤-3*B-4) := by
  have hR0 : 0≤R := by linarith
  have hBR : B≤R := by linarith
  have hlo := lower_subsolution g hR0 hBR ha.le ha1 hlam hplus hh hC
  have hup := upper_supersolution g hR0 hBR ha.le ha1 hminus hmargin hk lC
  have hlow := compare_barriers g R alpha (Real.log lam) ha ha1 hlo (x:=lowerVector H h R) (y:=x)
    (fun i => by rw [hfix])
  have hhigh := compare_barriers g R alpha (Real.log lam) ha ha1
    (x:=x) (y:=upperVector H k R B) (fun i => by rw [hfix]) hup
  constructor
  · intro i hi
    have hi' := hlow i
    rw [lowerVector,if_pos hi] at hi'
    exact (hh i hi).1.trans hi'
  · intro i hi
    have hi' := hhigh i
    rw [upperVector,if_neg hi] at hi'
    linarith [(hk i hi).2]
/-- The exact all-state classification rule, independent of previously finding the certificates. -/
theorem approximate_classification (g : Game D T P) {H : Finset D} {tau : T→P} {sigma : D→T}
    {h k : D→ℝ} {B alpha r e U : ℝ}
    (hB1 : 1≤B) (ha : 0<alpha) (ha1 : alpha≤1/2)
    (hr : 1<r) (he : 0<e) (he8 : e<1/8) (hU : r≤U)
    (ham : alpha*(4*B+4)≤e/(4*U))
    (hh : ∀ i∈H,-B≤h i ∧ h i≤0) (hk : ∀ i∉H,-B≤k i ∧ k i≤0)
    (hC : HighCertificate g H tau h (r-e/2))
    (lC : LowCertificate g H sigma k (r-3*e/2)) :
    ∃! x : D→ℝ, clipped g (4*B+4) alpha (Real.log (r-e)) x=x ∧
      ∀ a : D→ℝ, (∀ i,|a i-x i|≤1) → ∀ i,i∈H ↔ -2*B-2≤a i := by
  obtain ⟨x,hfix,hu⟩ := clipped_unique_fixed g (4*B+4) alpha (Real.log (r-e)) ha (by linarith)
  refine ⟨x,⟨hfix,?_⟩,fun y hy => hu y hy.1⟩
  have ⟨hl,hh'⟩ := fixed_point_barriers g hB1 rfl ha (by linarith)
    (by linarith : 0<r-e) (by linarith : r-e≤r-e/2) (by linarith : 0<r-3*e/2)
    (source_margin hr he he8 hU ham) hh hk hC lC hfix
  intro a hap i
  have hab := abs_le.mp (hap i)
  constructor
  · intro hi; linarith [hl i hi]
  · intro h; by_contra hi; linarith [hh' i hi]
end
end EntGame

#print axioms EntGame.log_margin
#print axioms EntGame.source_margin
#print axioms EntGame.fixed_point_barriers
#print axioms EntGame.approximate_classification
