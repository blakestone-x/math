import Mathlib.Data.Complex.Basic
import Mathlib.Tactic

namespace GaussianQFI
open Complex

noncomputable section

def cross (u v : ℂ) : ℝ := u.re * v.im - u.im * v.re

def physicalForm (x y c σ : ℝ) (u v : ℂ) : ℝ :=
  x * Complex.normSq u + y * Complex.normSq v +
    2 * c * (u.re * v.re + u.im * v.im) + σ * cross u v

theorem physicalForm_completed_square (x y c σ : ℝ) (u v : ℂ)
    (hx : x ≠ 0) (hσ : σ ^ 2 = 1) :
    physicalForm x y c σ u v =
      x * (u.re + c / x * v.re + σ / (2*x) * v.im)^2 +
      x * (u.im + c / x * v.im - σ / (2*x) * v.re)^2 +
      (y - (c^2 + 1/4) / x) * Complex.normSq v := by
  unfold physicalForm cross
  simp only [Complex.normSq_apply]
  field_simp
  ring_nf
  nlinarith only [hσ, congrArg (fun t : ℝ => t * v.re ^ 2) hσ,
    congrArg (fun t : ℝ => t * v.im ^ 2) hσ]

theorem physicalForm_nonneg (x y c σ : ℝ) (u v : ℂ)
    (hx : 0 < x) (hdet : 1 / 4 ≤ x*y-c^2) (hσ : σ^2=1) :
    0 ≤ physicalForm x y c σ u v := by
  rw [physicalForm_completed_square _ _ _ _ _ _ (ne_of_gt hx) hσ]
  have h : 0 ≤ y - (c^2 + 1/4)/x := by
    apply sub_nonneg.mpr
    rw [div_le_iff₀ hx]
    linarith
  exact add_nonneg (add_nonneg (by positivity) (by positivity)) (mul_nonneg h (normSq_nonneg v))

theorem physicalForm_strict (x y c σ : ℝ) (u v : ℂ)
    (hx : 0 < x) (hdet : 1 / 4 < x*y-c^2) (hσ : σ^2=1)
    (hn : u ≠ 0 ∨ v ≠ 0) :
    0 < physicalForm x y c σ u v := by
  rw [physicalForm_completed_square _ _ _ _ _ _ (ne_of_gt hx) hσ]
  have h : 0 < y - (c^2 + 1/4)/x := by
    apply sub_pos.mpr
    rw [div_lt_iff₀ hx]
    linarith
  by_cases hv : v = 0
  · have hu : u ≠ 0 := hn.resolve_right (not_not.mpr hv)
    have hh := (Complex.normSq_pos).mpr hu
    rw [Complex.normSq_apply] at hh
    subst v
    simp only [zero_re, zero_im, mul_zero, add_zero, sub_zero, normSq_zero]
    nlinarith [mul_pos hx hh]
  · exact add_pos_of_nonneg_of_pos (by positivity) (mul_pos h ((normSq_pos).mpr hv))

theorem physicalForm_cross_zero_positive (x y c σ : ℝ) (u v : ℂ)
    (hx : 0 < x) (hdet : 0 < x*y-c^2)
    (hn : u ≠ 0 ∨ v ≠ 0) (hc : cross u v = 0) :
    0 < physicalForm x y c σ u v := by
  unfold physicalForm
  rw [hc, mul_zero, add_zero]
  have hh : x * normSq u + y * normSq v + 2*c*(u.re*v.re+u.im*v.im) =
      x * (u.re+c/x*v.re)^2 + x * (u.im+c/x*v.im)^2 +
      (y - c^2/x)*normSq v := by
    simp only [normSq_apply]
    field_simp
    <;> ring
  rw [hh]
  have ht : 0 < y-c^2/x := by
    apply sub_pos.mpr
    rw [div_lt_iff₀ hx]
    linarith
  by_cases hv : v = 0
  · have hu : u ≠ 0 := hn.resolve_right (not_not.mpr hv)
    have hp := normSq_pos.mpr hu
    rw [normSq_apply] at hp
    subst v
    simp only [zero_re, zero_im, mul_zero, add_zero, normSq_zero]
    nlinarith [mul_pos hx hp]
  · exact add_pos_of_nonneg_of_pos (by positivity) (mul_pos ht (normSq_pos.mpr hv))

def realCombo (a b : ℝ) (u v : ℂ) : ℂ := (a:ℂ)*u+(b:ℂ)*v

theorem realCombo_cross (a b c d : ℝ) (u v : ℂ) :
    cross (realCombo a b u v) (realCombo c d u v) =
      (a*d-b*c)*cross u v := by
  unfold cross realCombo
  simp only [add_re, add_im, mul_re, mul_im, ofReal_re, ofReal_im, zero_mul, sub_zero,
    add_zero]
  ring

theorem one_real_relation_cross_zero (a b : ℝ) (u v : ℂ)
    (hab : a ≠ 0 ∨ b ≠ 0) (h : realCombo a b u v = 0) :
    cross u v = 0 := by
  have hr := congrArg Complex.re h
  have hi := congrArg Complex.im h
  simp [realCombo] at hr hi
  by_cases ha : a = 0
  · have hb := hab.resolve_left (not_not.mpr ha)
    have h' : b * cross u v = 0 := by
      unfold cross
      linear_combination u.re * hi - u.im * hr
    exact (mul_eq_zero.mp h').resolve_left hb
  · have h' : a * cross u v = 0 := by
      unfold cross
      linear_combination v.im * hr - v.re * hi
    exact (mul_eq_zero.mp h').resolve_left ha

/-- Real transpose block action, followed by an arbitrary complex invertible bath
resolvent and arbitrary ancilla memory block. The actual source transfers are
of exactly this form after taking adjoints. -/
theorem transfer_physical_strict
    (v x y c σ : ℝ)
    (a b e f g h j k : ℝ)
    (B C : ℂ × ℂ → ℂ × ℂ)
    (hB : Function.Injective B) (hB0 : B (0,0) = (0,0))
    (hC0 : C (0,0) = (0,0))
    (hv : 1/2 < v) (hx : 0 < x) (hdet : 1/4 ≤ x*y-c^2)
    (hσ : σ^2=1)
    (hR : a ≠ 0 ∨ b ≠ 0 ∨ e ≠ 0 ∨ f ≠ 0)
    (hRS : ∀ u w : ℂ,
      realCombo a b u w = 0 → realCombo e f u w = 0 →
      realCombo g h u w = 0 → realCombo j k u w = 0 → u = 0 ∧ w = 0)
    (u w : ℂ) (hn : u ≠ 0 ∨ w ≠ 0) :
    0 <
      physicalForm v v 0 σ
        (B (realCombo a b u w, realCombo e f u w)).1
        (B (realCombo a b u w, realCombo e f u w)).2 +
      physicalForm x y c σ
        (realCombo g h u w + (C (realCombo a b u w, realCombo e f u w)).1)
        (realCombo j k u w + (C (realCombo a b u w, realCombo e f u w)).2) := by
  have hv' : 0 < v := by linarith
  have hvd : 1/4 < v*v-0^2 := by nlinarith
  let r := (realCombo a b u w, realCombo e f u w)
  by_cases hr : r = (0,0)
  · have hcr : realCombo a b u w = 0 ∧ realCombo e f u w = 0 := Prod.mk.inj hr
    have hcross : cross u w = 0 := by
      rcases hR with ha | hb | he | hf
      · exact one_real_relation_cross_zero a b u w (Or.inl ha) hcr.1
      · exact one_real_relation_cross_zero a b u w (Or.inr hb) hcr.1
      · exact one_real_relation_cross_zero e f u w (Or.inl he) hcr.2
      · exact one_real_relation_cross_zero e f u w (Or.inr hf) hcr.2
    have hsn : realCombo g h u w ≠ 0 ∨ realCombo j k u w ≠ 0 := by
      by_contra hbad
      push Not at hbad
      obtain ⟨hu,hw⟩ := hRS u w hcr.1 hcr.2 hbad.1 hbad.2
      exact hn.elim (fun hu' => hu' hu) (fun hw' => hw' hw)
    have hc := realCombo_cross g h j k u w
    rw [hcross, mul_zero] at hc
    change 0 < physicalForm v v 0 σ (B r).1 (B r).2 +
      physicalForm x y c σ (realCombo g h u w + (C r).1)
        (realCombo j k u w + (C r).2)
    rw [hr,hB0,hC0]
    simp only [add_zero]
    have hb : physicalForm v v 0 σ 0 0 = 0 := by simp [physicalForm,cross]
    rw [hb,zero_add]
    exact physicalForm_cross_zero_positive x y c σ _ _ hx (by linarith) hsn hc
  · have hbr : (B r).1 ≠ 0 ∨ (B r).2 ≠ 0 := by
      by_contra hbad
      push Not at hbad
      apply hr
      apply hB
      rw [hB0]
      exact Prod.ext hbad.1 hbad.2
    exact add_pos_of_pos_of_nonneg
      (physicalForm_strict v v 0 σ _ _ hv' hvd hσ hbr)
      (physicalForm_nonneg x y c σ _ _ hx hdet hσ)

/-- Actual diagonal SLD solve for V=diag(x,y), B=du I,
with canonical commutator J and half-anticommutator normalization. -/
def diagonalSLD (x y b : ℝ) : ℝ × ℝ :=
  (b*(y^2+1/4)/(x^2*y^2-1/16), b*(x^2+1/4)/(x^2*y^2-1/16))

def diagonalAction (x y : ℝ) (l : ℝ × ℝ) : ℝ × ℝ :=
  (x^2*l.1-l.2/4, y^2*l.2-l.1/4)

def diagonalQFI (x y b : ℝ) : ℝ :=
  b*(diagonalSLD x y b).1/2+b*(diagonalSLD x y b).2/2

theorem diagonalSLD_exact (x y b : ℝ)
    (h : x^2*y^2-1/16 ≠ 0) :
    diagonalAction x y (diagonalSLD x y b) = (b,b) := by
  apply Prod.ext <;> simp only [diagonalAction,diagonalSLD] <;>
    generalize hD : x^2*y^2-1/16 = D at h ⊢ <;>
    field_simp [h] <;> linear_combination b * 16 * hD

theorem diagonalSLD_unique (x y b : ℝ)
    (h : x^2*y^2-1/16 ≠ 0) (L : ℝ × ℝ)
    (hL : diagonalAction x y L = (b,b)) :
    L = diagonalSLD x y b := by
  have h1 := congrArg Prod.fst hL
  have h2 := congrArg Prod.snd hL
  simp [diagonalAction] at h1 h2
  apply Prod.ext <;> simp only [diagonalSLD]
  · apply (eq_div_iff h).2
    linear_combination y^2*h1+h2/4
  · apply (eq_div_iff h).2
    linear_combination x^2*h2+h1/4

theorem diagonalQFI_formula (x y b : ℝ)
    (h : x^2*y^2-1/16 ≠ 0) :
    diagonalQFI x y b = (b^2/2)*(x^2+y^2+1/2)/(x^2*y^2-1/16) := by
  simp only [diagonalQFI,diagonalSLD]
  field_simp
  <;> ring

theorem thermalQFI_formula (v d : ℝ) (hv : 1/2 < v) :
    diagonalQFI v v d = d^2/(v^2-1/4) := by
  have h1 : 0 < v^2-1/4 := by nlinarith
  have h2 : 0 < v^4-1/16 := by nlinarith [sq_nonneg (v^2-1/4)]
  have h3 : v^2*v^2-1/16 ≠ 0 := by nlinarith
  rw [diagonalQFI_formula v v d h3]
  have h4 : v^2*v^2-1/16 = (v^2-1/4)*(v^2+1/4) := by ring
  rw [h4]
  have h5 : v^2+1/4 ≠ 0 := by positivity
  field_simp [ne_of_gt h1,h5]
  <;> ring

theorem source_vacuum_QFI (Δ d u : ℝ) (hΔ : 0 < Δ) (hu : 0 < u) :
    diagonalQFI (1/2+Δ*u) (1/2+Δ*u) (d*u) =
      d^2*u/(Δ*(1+Δ*u)) := by
  have h : 0 < Δ*u := mul_pos hΔ hu
  rw [thermalQFI_formula _ _ (by linarith)]
  have h' : (1/2+Δ*u)^2-1/4 = Δ*u*(1+Δ*u) := by ring
  rw [h']
  have hz : 1+Δ*u ≠ 0 := by positivity
  field_simp [ne_of_gt hΔ,ne_of_gt hu,hz]
  <;> ring


/-- Actual Hermitian quadratic expression for a one-mode covariance plus
or minus iJ/2. Our cross convention corresponds to sign -σ. -/
theorem physicalForm_hermitian (x y c σ : ℝ) (u v : ℂ) :
    physicalForm x y c σ u v =
      (star u * (((x:ℂ)*u + ((c:ℂ)-(σ:ℂ)*Complex.I/2)*v)) +
       star v * (((c:ℂ)+(σ:ℂ)*Complex.I/2)*u+(y:ℂ)*v)).re := by
  simp [physicalForm,cross,Complex.normSq_apply]
  ring

/-- Explicit source superoperator on real symmetric 2×2 entries:
D(X)=V X V+J X J/4, V=diag(x,y), J=[[0,1],[-1,0]]. -/
def symmetricAction (x y : ℝ) (L : ℝ × ℝ × ℝ) : ℝ × ℝ × ℝ :=
  (x^2*L.1-L.2.2/4, (x*y+1/4)*L.2.1, y^2*L.2.2-L.1/4)

/-- Physical mixed diagonal V. The actual off-diagonal SLD entry vanishes,
and the diagonal pair is the unique explicit solve. -/
theorem symmetricSLD_exists_unique (x y b : ℝ) (hx : 0 < x) (hy : 0 < y)
    (hxy : 1/4 < x*y) :
    ∃! L : ℝ × ℝ × ℝ, symmetricAction x y L = (b,0,b) := by
  have hh : x^2*y^2-1/16 ≠ 0 := by
    have hp : 0 < (x*y-1/4)*(x*y+1/4) := mul_pos (by linarith) (by positivity)
    nlinarith
  refine ⟨((diagonalSLD x y b).1,0,(diagonalSLD x y b).2),?_,?_⟩
  · have hd := diagonalSLD_exact x y b hh
    have h1 := congrArg Prod.fst hd
    have h2 := congrArg Prod.snd hd
    simp only [diagonalAction] at h1 h2
    simp [symmetricAction,h1,h2]
  · intro L hL
    have h1 := congrArg Prod.fst hL
    have h2 := congrArg (fun t : ℝ × ℝ × ℝ => t.2.1) hL
    have h3 := congrArg (fun t : ℝ × ℝ × ℝ => t.2.2) hL
    simp only [symmetricAction] at h1 h2 h3
    have hxy' : x*y+1/4 ≠ 0 := by positivity
    have hm : L.2.1 = 0 := (mul_eq_zero.mp h2).resolve_left hxy'
    have hpair : diagonalAction x y (L.1,L.2.2) = (b,b) := by
      exact Prod.ext h1 h3
    have ht := diagonalSLD_unique x y b hh (L.1,L.2.2) hpair
    have hf : L.1 = (diagonalSLD x y b).1 := congrArg (fun t : ℝ × ℝ => t.1) ht
    have hs := congrArg (Prod.snd : ℝ × ℝ → ℝ) ht
    exact Prod.ext hf (Prod.ext hm hs)

theorem literal_printed_thermal_witness :
    diagonalQFI 1 1 1 = 4/3 ∧ (1:ℝ)^2/(1^2+1)=1/2 := by
  rw [thermalQFI_formula 1 1 (by norm_num)]
  norm_num

end
end GaussianQFI

#print axioms GaussianQFI.physicalForm_completed_square
#print axioms GaussianQFI.physicalForm_nonneg
#print axioms GaussianQFI.physicalForm_strict
#print axioms GaussianQFI.physicalForm_cross_zero_positive
#print axioms GaussianQFI.realCombo_cross
#print axioms GaussianQFI.one_real_relation_cross_zero
#print axioms GaussianQFI.transfer_physical_strict
#print axioms GaussianQFI.diagonalSLD_exact
#print axioms GaussianQFI.diagonalSLD_unique
#print axioms GaussianQFI.diagonalQFI_formula
#print axioms GaussianQFI.thermalQFI_formula
#print axioms GaussianQFI.source_vacuum_QFI

#print axioms GaussianQFI.physicalForm_hermitian
#print axioms GaussianQFI.symmetricSLD_exists_unique
#print axioms GaussianQFI.literal_printed_thermal_witness
