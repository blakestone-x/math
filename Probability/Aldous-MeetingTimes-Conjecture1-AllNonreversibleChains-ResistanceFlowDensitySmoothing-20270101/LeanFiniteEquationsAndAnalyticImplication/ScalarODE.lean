import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic
namespace AldousMeeting
open Set Filter

theorem riccati_bound (A D : ℝ→ℝ) (R t : ℝ) (hR : 0<R) (ht : 0<t)
    (hn : ∀ u≥0,0≤A u) (hd : ∀u≥0,HasDerivAt A (D u) u)
    (hi : ∀u≥0,D u≤ -2*(A u)^2/R) : A t≤R/(2*t) := by
  have hm : AntitoneOn A (Ici 0) := by
    apply antitoneOn_of_deriv_nonpos (convex_Ici 0)
    · intro u hu
      exact (hd u hu).continuousAt.continuousWithinAt
    · intro u hu
      exact (hd u (interior_subset hu)).differentiableAt.differentiableWithinAt
    · intro u hu
      rw [(hd u (interior_subset hu)).deriv]
      exact (hi u (interior_subset hu)).trans (div_nonpos_of_nonpos_of_nonneg (by nlinarith [sq_nonneg (A u)]) hR.le)
  rcases (hn t ht.le).eq_or_lt' with hz|hp
  · rw [hz]
    exact div_nonneg hR.le (by positivity)
  · have hpos (u : ℝ) (hu : u∈Icc 0 t) : 0<A u :=
      hp.trans_le (hm hu.1 ht.le hu.2)
    let B : ℝ→ℝ := fun u=>(A u)⁻¹-2*u/R
    have hB (u : ℝ) (hu : u∈Icc 0 t) :
        HasDerivAt B (-D u/(A u)^2-2/R) u := by
      have H:=((hd u hu.1).inv (hpos u hu).ne').sub (((hasDerivAt_id u).const_mul 2).div_const R)
      convert H using 1
      ring
    have hBm : MonotoneOn B (Icc 0 t) := by
      apply monotoneOn_of_deriv_nonneg (convex_Icc 0 t)
      · intro u hu; exact (hB u hu).continuousAt.continuousWithinAt
      · intro u hu; exact (hB u (interior_subset hu)).differentiableAt.differentiableWithinAt
      · intro u hu
        have hu' : u∈Icc 0 t := interior_subset hu
        rw [(hB u hu').deriv]
        have hs : 0<(A u)^2 := sq_pos_of_pos (hpos u hu')
        have hD:=hi u hu'.1
        have H : 2/R ≤ -D u/(A u)^2 := by
          apply (le_div_iff₀ hs).mpr
          convert neg_le_neg hD using 1
          ring
        linarith
    have H:=hBm (show 0∈Icc 0 t by exact ⟨le_rfl,ht.le⟩)
      (show t∈Icc 0 t by exact ⟨ht.le,le_rfl⟩) ht.le
    change (A 0)⁻¹-2*0/R≤(A t)⁻¹-2*t/R at H
    have H0 : 0≤(A 0)⁻¹ := inv_nonneg.mpr (hn 0 le_rfl)
    have H1 : 2*t/R≤(A t)⁻¹ := by simp at H; linarith
    have H2 := mul_le_mul_of_nonneg_right H1 hp.le
    rw [inv_mul_cancel₀ hp.ne'] at H2
    apply (le_div_iff₀ (show 0<2*t by positivity)).mpr
    have H3 := mul_le_mul_of_nonneg_right H2 hR.le
    field_simp [hR.ne'] at H3
    nlinarith

theorem exponential_decay (A D : ℝ→ℝ) (k t : ℝ) (ht : 0≤t)
    (hd : ∀u≥0,HasDerivAt A (D u) u)
    (hi : ∀u≥0,D u≤ -k*A u) :
    A t≤Real.exp (-k*t)*A 0 := by
  let B : ℝ→ℝ := fun u=>Real.exp (k*u)*A u
  have hB (u : ℝ) (hu : 0≤u) :
      HasDerivAt B (Real.exp (k*u)*(D u+k*A u)) u := by
    have H:=(((hasDerivAt_id u).const_mul k).exp).mul (hd u hu)
    convert H using 1
    simp [id]
    ring
  have hm : AntitoneOn B (Ici 0) := by
    apply antitoneOn_of_deriv_nonpos (convex_Ici 0)
    · intro u hu; exact (hB u hu).continuousAt.continuousWithinAt
    · intro u hu; exact (hB u (interior_subset hu)).differentiableAt.differentiableWithinAt
    · intro u hu
      rw [(hB u (interior_subset hu)).deriv]
      exact mul_nonpos_of_nonneg_of_nonpos (Real.exp_nonneg _) (by linarith [hi u (interior_subset hu)])
  have H:=hm (show (0:ℝ)∈Ici 0 by simp) (show t∈Ici 0 from ht) ht
  change Real.exp (k*t)*A t≤Real.exp (k*0)*A 0 at H
  simp at H
  have Hp:=Real.exp_pos (k*t)
  have H' : A t≤A 0/Real.exp (k*t) := (le_div_iff₀ Hp).mpr (by nlinarith)
  simpa [div_eq_mul_inv,mul_comm,neg_mul,Real.exp_neg] using H'

end AldousMeeting

#print axioms AldousMeeting.riccati_bound
#print axioms AldousMeeting.exponential_decay
