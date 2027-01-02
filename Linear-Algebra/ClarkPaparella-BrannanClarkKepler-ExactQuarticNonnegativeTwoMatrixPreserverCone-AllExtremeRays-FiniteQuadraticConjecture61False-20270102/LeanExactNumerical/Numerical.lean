
import Mathlib.Data.Real.Sqrt
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Tactic.NoncommRing
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases

noncomputable section
namespace Quartic

abbrev Coeff := Fin 5 → ℝ
def evenPart (p : Coeff) (x : ℝ) := p 0 - p 2*x^2 + p 4*x^4
def oddPart (p : Coeff) (x : ℝ) := p 1*x + p 3*x^3
def value (p : Coeff) (x : ℝ) := evenPart p x + oddPart p x
def derivPart (p : Coeff) (x : ℝ) := p 1 - 2*p 2*x + 3*p 3*x^2 + 4*p 4*x^3
def Signs (p : Coeff) : Prop := 0 ≤ p 0 ∧ 0 ≤ p 1 ∧ 0 ≤ p 3 ∧ 0 ≤ p 4

def ScalarCone (p : Coeff) : Prop :=
  (∀ x ≥ 0, 0 ≤ evenPart p x) ∧
  (∀ x ≥ 0, 0 ≤ oddPart p x) ∧
  (∀ x ≥ 0, 0 ≤ derivPart p x)

def SpectralCone (p : Coeff) : Prop :=
  ScalarCone p ∧ ∀ u l : ℝ, 0 < u → u ≤ l → 0 ≤ u*value p l + l*value p (-u)

def critical (p : Coeff) : ℝ :=
  (-3*p 3 + Real.sqrt (9*(p 3)^2 + 24*p 4*p 2)) / (12*p 4)

theorem scalar_signs (p : Coeff) (hp : ScalarCone p) : Signs p := by
  have ha0 := hp.1 0 (by norm_num)
  have ha1 := hp.2.2 0 (by norm_num)
  norm_num [evenPart] at ha0
  norm_num [derivPart] at ha1
  refine ⟨ha0,ha1,?_,?_⟩
  · by_contra! hc
    let x := Real.sqrt ((p 1 + 1)/(-p 3))
    have harg : 0 < (p 1 + 1)/(-p 3) := div_pos (by linarith) (by linarith)
    have hx : 0 < x := Real.sqrt_pos.2 harg
    have hsq : x^2 = (p 1+1)/(-p 3) := Real.sq_sqrt harg.le
    have hh := hp.2.1 x hx.le
    have hh' : 0 ≤ p 1 + p 3*x^2 := by
      apply nonneg_of_mul_nonneg_left _ hx
      calc
        (p 1 + p 3*x^2)*x = oddPart p x := by unfold oddPart; ring
        _ ≥ 0 := hh
    rw [hsq] at hh'
    have he : p 3*((p 1+1)/(-p 3)) = -(p 1+1) := by field_simp [hc.ne]
    rw [he] at hh'
    linarith
  · by_contra! hd
    let y := max 1 ((|p 0| + |p 2| + 1)/(-p 4))
    let x := Real.sqrt y
    have hy : 1 ≤ y := le_max_left _ _
    have hx : 0 ≤ x := Real.sqrt_nonneg _
    have hsq : x^2=y := Real.sq_sqrt (by linarith)
    have hy2 : (|p 0| + |p 2| + 1)/(-p 4) ≤ y := le_max_right _ _
    have hmul := (div_le_iff₀ (show 0 < -p 4 by linarith)).mp hy2
    have he := hp.1 x hx
    unfold evenPart at he
    rw [show x^4=(x^2)^2 by ring,hsq] at he
    have hbound : p 0 - p 2*y + p 4*y^2 ≤ -1 := by
      have h0 : p 0 ≤ |p 0| *y := le_trans (le_abs_self _) (by nlinarith [abs_nonneg (p 0)])
      have hb : -(p 2)*y ≤ |p 2| *y := mul_le_mul_of_nonneg_right (neg_le_abs _) (by linarith)
      have hc : (|p 0| + |p 2| + 1)*y ≤ y*(-p 4)*y := by
        have hh := mul_le_mul_of_nonneg_right hmul (by linarith : 0 ≤ y)
        nlinarith
      nlinarith
    linarith

theorem even_iff (p : Coeff) (hb : 0 < p 2) :
    (∀ x ≥ 0, 0 ≤ evenPart p x) ↔ 0 < p 4 ∧ p 2^2/(4*p 4) ≤ p 0 := by
  constructor
  · intro h
    have hd0 : 0 ≤ p 4 := by
      -- Directly test the even part at large squared argument if the quartic coefficient is negative.
      by_contra! hd
      let y := max 1 ((|p 0| + |p 2|+1)/(-p 4))
      let x := Real.sqrt y
      have hy : 1 ≤ y := le_max_left _ _
      have hx := Real.sqrt_nonneg y
      have hs : x^2=y := Real.sq_sqrt (by linarith)
      have hy2 : (|p 0| + |p 2| + 1)/(-p 4) ≤ y := le_max_right _ _
      have hh := (div_le_iff₀ (show 0 < -p 4 by linarith)).mp hy2
      have he := h x hx
      unfold evenPart at he
      rw [show x^4=(x^2)^2 by ring,hs] at he
      have h0 : p 0 ≤ |p 0| := le_abs_self _
      have hm := mul_le_mul_of_nonneg_right hh (by linarith : 0 ≤ y)
      nlinarith [mul_nonneg (abs_nonneg (p 0)) (by linarith : 0 ≤ y-1),
        mul_nonneg (abs_nonneg (p 2)) (by linarith : 0 ≤ y),mul_nonneg hb.le (by linarith : 0 ≤ y)]
    have hd : 0 < p 4 := by
      by_contra! hnd
      have hz : p 4=0 := le_antisymm hnd hd0
      let y := (|p 0|+1)/p 2
      let x := Real.sqrt y
      have hy : 0 ≤ y := div_nonneg (by positivity) hb.le
      have hs : x^2=y := Real.sq_sqrt hy
      have he := h x (Real.sqrt_nonneg _)
      unfold evenPart at he
      rw [hs,hz,zero_mul,add_zero] at he
      have hh : p 2*y= |p 0|+1 := by dsimp [y]; field_simp
      rw [hh] at he
      linarith [le_abs_self (p 0)]
    refine ⟨hd,?_⟩
    let x := Real.sqrt (p 2/(2*p 4))
    have hs : x^2=p 2/(2*p 4) := Real.sq_sqrt (by positivity)
    have he := h x (Real.sqrt_nonneg _)
    unfold evenPart at he
    rw [show x^4=(x^2)^2 by ring,hs] at he
    have hid : p 0 - p 2*(p 2/(2*p 4)) + p 4*(p 2/(2*p 4))^2 =
        p 0 - p 2^2/(4*p 4) := by field_simp; ring
    rw [hid] at he
    linarith
  · rintro ⟨hd,ha⟩ x hx
    have he : evenPart p x = p 0-p 2^2/(4*p 4)+p 4*(x^2-p 2/(2*p 4))^2 := by
      unfold evenPart
      field_simp
      ring
    rw [he]
    exact add_nonneg (sub_nonneg.mpr ha) (mul_nonneg hd.le (sq_nonneg _))

theorem critical_spec (p : Coeff) (hb : 0 < p 2) (hc : 0 ≤ p 3) (hd : 0 < p 4) :
    0 < critical p ∧ p 2=3*p 3*critical p + 6*p 4*(critical p)^2 := by
  let S := Real.sqrt (9*(p 3)^2+24*p 4*p 2)
  have harg : 0 ≤ 9*(p 3)^2+24*p 4*p 2 := by positivity
  have hs : S^2=9*(p 3)^2+24*p 4*p 2 := Real.sq_sqrt harg
  have hSn : 0 ≤ S := Real.sqrt_nonneg _
  have hS : 3*p 3 < S := by
    by_contra! hn
    have hh : S^2 ≤ (3*p 3)^2 := by nlinarith
    nlinarith [mul_pos hd hb]
  constructor
  · unfold critical
    exact div_pos (by change 0 < -3*p 3 + S; linarith) (by positivity)
  · change p 2 = 3*p 3*((-3*p 3+S)/(12*p 4)) + 6*p 4*((-3*p 3+S)/(12*p 4))^2
    field_simp
    nlinarith [mul_pos hd hb]

theorem critical_unique (p : Coeff) (hc : 0 ≤ p 3) (hd : 0 < p 4)
    (r s : ℝ) (hr : 0 < r) (hs : 0 < s)
    (h1 : p 2=3*p 3*r+6*p 4*r^2) (h2 : p 2=3*p 3*s+6*p 4*s^2) : r=s := by
  have he : (r-s)*(3*p 3+6*p 4*(r+s))=0 := by nlinarith
  have hp : 0 < 3*p 3+6*p 4*(r+s) := by positivity
  exact sub_eq_zero.mp ((mul_eq_zero.mp he).resolve_right hp.ne')

theorem deriv_factor (p : Coeff) (r x : ℝ) (h : p 2=3*p 3*r+6*p 4*r^2) :
    derivPart p x = p 1-3*p 3*r^2-8*p 4*r^3 +
      (x-r)^2*(4*p 4*x+8*p 4*r+3*p 3) := by
  unfold derivPart
  rw [h]
  ring

theorem deriv_iff (p : Coeff) (r : ℝ) (hr : 0 < r) (hc : 0 ≤ p 3) (hd : 0 ≤ p 4)
    (h : p 2=3*p 3*r+6*p 4*r^2) :
    (∀ x ≥ 0, 0 ≤ derivPart p x) ↔ 3*p 3*r^2+8*p 4*r^3 ≤ p 1 := by
  constructor
  · intro hh
    have he := hh r hr.le
    rw [deriv_factor p r r h] at he
    simp at he
    linarith
  · intro hh x hx
    rw [deriv_factor p r x h]
    have h0 : 0 ≤ p 1-3*p 3*r^2-8*p 4*r^3 := by linarith
    exact add_nonneg h0 (mul_nonneg (sq_nonneg _) (by positivity))

theorem scalar_nonnegative (p : Coeff) (h : Signs p) (hb : p 2 ≤ 0) : ScalarCone p := by
  obtain ⟨h0,h1,h3,h4⟩ := h
  constructor
  · intro x hx
    unfold evenPart
    have hh : 0 ≤ -p 2*x^2 := mul_nonneg (neg_nonneg.mpr hb) (sq_nonneg _)
    nlinarith [mul_nonneg h4 (pow_nonneg hx 4)]
  · constructor
    · intro x hx
      unfold oddPart
      positivity
    · intro x hx
      unfold derivPart
      have hh : 0 ≤ -2*p 2*x := by nlinarith [mul_nonneg (neg_nonneg.mpr hb) hx]
      nlinarith [mul_nonneg h3 (sq_nonneg x),mul_nonneg h4 (pow_nonneg hx 3)]

theorem scalar_numeric (p : Coeff) :
    ScalarCone p ↔ Signs p ∧ (p 2 ≤ 0 ∨ (0 < p 2 ∧ 0 < p 4 ∧
      p 2^2/(4*p 4) ≤ p 0 ∧ 3*p 3*(critical p)^2+8*p 4*(critical p)^3 ≤ p 1)) := by
  constructor
  · intro h
    have hs := scalar_signs p h
    refine ⟨hs,?_⟩
    by_cases hb : 0 < p 2
    · obtain ⟨hd,h0⟩ := (even_iff p hb).mp h.1
      obtain ⟨hr,he⟩ := critical_spec p hb hs.2.2.1 hd
      exact Or.inr ⟨hb,hd,h0,(deriv_iff p _ hr hs.2.2.1 hd.le he).mp h.2.2⟩
    · exact Or.inl (le_of_not_gt hb)
  · rintro ⟨hs,hb|⟨hb,hd,h0,h1⟩⟩
    · exact scalar_nonnegative p hs hb
    · obtain ⟨hr,he⟩ := critical_spec p hb hs.2.2.1 hd
      refine ⟨(even_iff p hb).mpr ⟨hd,h0⟩,?_,(deriv_iff p _ hr hs.2.2.1 hd.le he).mpr h1⟩
      intro x hx
      unfold oddPart
      exact add_nonneg (mul_nonneg hs.2.1 hx) (mul_nonneg hs.2.2.1 (pow_nonneg hx 3))

theorem scalar_spectral (p : Coeff) (h : ScalarCone p) (u l : ℝ) (hu : 0 < u) (hul : u ≤ l) :
    0 ≤ u*value p l+l*value p (-u) := by
  have hs := scalar_signs p h
  have hl : 0 < l := lt_of_lt_of_le hu hul
  let x := Real.sqrt (u*l)
  have hx : x^2=u*l := Real.sq_sqrt (by positivity)
  have he := h.1 x (Real.sqrt_nonneg _)
  unfold evenPart at he
  rw [show x^4=(x^2)^2 by ring,hx] at he
  have hid : u*value p l+l*value p (-u) =
      (u+l)*(p 0-p 2*(u*l)+p 4*(u*l)^2 + u*l*(p 3*(l-u)+p 4*(l-u)^2)) := by
    unfold value evenPart oddPart
    ring
  rw [hid]
  refine mul_nonneg (by positivity) (add_nonneg he (mul_nonneg (by positivity) ?_))
  exact add_nonneg (mul_nonneg hs.2.2.1 (sub_nonneg.mpr hul)) (mul_nonneg hs.2.2.2 (sq_nonneg _))

theorem scalar_spectral_iff (p : Coeff) : SpectralCone p ↔ ScalarCone p :=
  ⟨And.left,fun h => ⟨h,scalar_spectral p h⟩⟩

theorem value_monotone (p : Coeff) (h : ScalarCone p) (x y : ℝ) (hx : 0 ≤ x) (hxy : x ≤ y) :
    value p x ≤ value p y := by
  have hs := scalar_signs p h
  let m := (x+y)/2
  let a := (y-x)/2
  have hm : 0 ≤ m := by dsimp [m]; linarith
  have hder := h.2.2 m hm
  have he : value p y-value p x = (y-x)*(derivPart p m+(p 3+4*p 4*m)*a^2) := by
    unfold value evenPart oddPart derivPart
    dsimp [m,a]
    ring
  apply sub_nonneg.mp
  rw [he]
  exact mul_nonneg (sub_nonneg.mpr hxy)
    (add_nonneg hder (mul_nonneg (add_nonneg hs.2.2.1 (mul_nonneg (mul_nonneg (by norm_num) hs.2.2.2) hm)) (sq_nonneg _)))

theorem even_symm (p : Coeff) (x : ℝ) : evenPart p (-x)=evenPart p x := by unfold evenPart; ring
theorem odd_symm (p : Coeff) (x : ℝ) : oddPart p (-x)=-oddPart p x := by unfold oddPart; ring

theorem value_nonnegative (p : Coeff) (h : ScalarCone p) (x : ℝ) (hx : 0 ≤ x) : 0 ≤ value p x :=
  add_nonneg (h.1 x hx) (h.2.1 x hx)

theorem value_order_spectrum (p : Coeff) (h : ScalarCone p) (l m : ℝ)
    (_hl : 0 ≤ l) (hm : -l ≤ m) (hml : m ≤ l) : value p m ≤ value p l := by
  by_cases h0 : 0 ≤ m
  · exact value_monotone p h m l h0 hml
  · have hn : 0 ≤ -m := by linarith
    have hle : -m ≤ l := by linarith
    have ho := h.2.1 (-m) hn
    have hc : value p m ≤ value p (-m) := by
      unfold value
      rw [even_symm,odd_symm]
      rw [odd_symm] at ho
      linarith
    exact hc.trans (value_monotone p h (-m) l hn hle)

end Quartic
#print axioms Quartic.scalar_signs
#print axioms Quartic.even_iff
#print axioms Quartic.critical_spec
#print axioms Quartic.critical_unique
#print axioms Quartic.deriv_factor
#print axioms Quartic.deriv_iff
#print axioms Quartic.scalar_nonnegative
#print axioms Quartic.scalar_numeric

#print axioms Quartic.scalar_spectral
#print axioms Quartic.scalar_spectral_iff
#print axioms Quartic.value_monotone
#print axioms Quartic.even_symm
#print axioms Quartic.odd_symm
#print axioms Quartic.value_nonnegative
#print axioms Quartic.value_order_spectrum


namespace Quartic
abbrev Mat := Matrix (Fin 2) (Fin 2) ℝ
def matEval (p : Coeff) (A : Mat) : Mat :=
  p 0 • (1 : Mat) + p 1 • A - p 2 • A^2 + p 3 • A^3 + p 4 • A^4
def NonnegMat (A : Mat) : Prop := ∀ i j, 0 ≤ A i j
def MatrixCone (p : Coeff) : Prop := ∀ A : Mat, NonnegMat A → NonnegMat (matEval p A)

def trace2 (A : Mat) : ℝ := A 0 0 + A 1 1
def det2 (A : Mat) : ℝ := A 0 0*A 1 1 - A 0 1*A 1 0

theorem mat_square (A : Mat) : A^2 = trace2 A • A - det2 A • (1 : Mat) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [pow_two,Matrix.mul_apply,Fin.sum_univ_two,trace2,det2] <;> ring

theorem mat_cube (A : Mat) : A^3 =
    ((trace2 A)^2-det2 A) • A - (trace2 A*det2 A) • (1 : Mat) := by
  rw [show A^3=A^2*A by noncomm_ring,mat_square,sub_mul,Matrix.smul_mul,Matrix.smul_mul,one_mul,
    ← pow_two,mat_square]
  ext i j
  simp
  ring

theorem mat_fourth (A : Mat) : A^4 =
    ((trace2 A)^3-2*trace2 A*det2 A) • A -
      (((trace2 A)^2-det2 A)*det2 A) • (1 : Mat) := by
  rw [show A^4=A^3*A by noncomm_ring,mat_cube,sub_mul,Matrix.smul_mul,Matrix.smul_mul,one_mul,
    ← pow_two,mat_square]
  ext i j
  simp
  ring

def linCoeff (p : Coeff) (t d : ℝ) :=
  p 1-p 2*t+p 3*(t^2-d)+p 4*(t^3-2*t*d)
def constCoeff (p : Coeff) (t d : ℝ) :=
  p 0+p 2*d-p 3*t*d-p 4*(t^2-d)*d

theorem eval_split (p : Coeff) (A : Mat) :
    matEval p A = linCoeff p (trace2 A) (det2 A) • A +
      constCoeff p (trace2 A) (det2 A) • (1 : Mat) := by
  unfold matEval
  rw [mat_square,mat_cube,mat_fourth]
  ext i j
  simp [linCoeff,constCoeff]
  ring

theorem spectral_interpolate (p : Coeff) (A : Mat) (l m : ℝ)
    (ht : trace2 A=l+m) (hd : det2 A=l*m) :
    (l-m) • matEval p A =
      (value p l-value p m) • A + (l*value p m-m*value p l) • (1 : Mat) := by
  rw [eval_split,ht,hd]
  ext i j
  simp [linCoeff,constCoeff,value,evenPart,oddPart]
  ring

theorem repeated_interpolate (p : Coeff) (A : Mat) (l : ℝ)
    (ht : trace2 A=2*l) (hd : det2 A=l^2) :
    matEval p A = derivPart p l • A + (value p l-l*derivPart p l) • (1 : Mat) := by
  rw [eval_split,ht,hd]
  ext i j
  simp [linCoeff,constCoeff,value,evenPart,oddPart,derivPart]
  ring

def cycleMat (x : ℝ) : Mat := !![0,x;x,0]
def jordanMat (x : ℝ) : Mat := !![x,1;0,x]

theorem cycle_nonneg (x : ℝ) (hx : 0 ≤ x) : NonnegMat (cycleMat x) := by
  intro i j
  fin_cases i <;> fin_cases j <;> simp [cycleMat,hx]

theorem jordan_nonneg (x : ℝ) (hx : 0 ≤ x) : NonnegMat (jordanMat x) := by
  intro i j
  fin_cases i <;> fin_cases j <;> simp [jordanMat,hx]

theorem cycle_even (p : Coeff) (x : ℝ) : matEval p (cycleMat x) 0 0 = evenPart p x := by
  rw [eval_split]
  simp [trace2,det2,cycleMat,linCoeff,constCoeff,evenPart]
  ring

theorem cycle_odd (p : Coeff) (x : ℝ) : matEval p (cycleMat x) 0 1 = oddPart p x := by
  rw [eval_split]
  simp [trace2,det2,cycleMat,linCoeff,constCoeff,oddPart]
  ring

theorem jordan_deriv (p : Coeff) (x : ℝ) : matEval p (jordanMat x) 0 1 = derivPart p x := by
  rw [eval_split]
  simp [trace2,det2,jordanMat,linCoeff,constCoeff,derivPart]
  ring

theorem matrix_to_scalar (p : Coeff) (h : MatrixCone p) : ScalarCone p := by
  refine ⟨?_,?_,?_⟩
  · intro x hx
    have hh := h (cycleMat x) (cycle_nonneg x hx) 0 0
    rw [cycle_even] at hh
    exact hh
  · intro x hx
    have hh := h (cycleMat x) (cycle_nonneg x hx) 0 1
    rw [cycle_odd] at hh
    exact hh
  · intro x hx
    have hh := h (jordanMat x) (jordan_nonneg x hx) 0 1
    rw [jordan_deriv] at hh
    exact hh

end Quartic
#print axioms Quartic.mat_square
#print axioms Quartic.mat_cube
#print axioms Quartic.mat_fourth
#print axioms Quartic.eval_split
#print axioms Quartic.spectral_interpolate
#print axioms Quartic.repeated_interpolate
#print axioms Quartic.cycle_nonneg
#print axioms Quartic.jordan_nonneg
#print axioms Quartic.cycle_even
#print axioms Quartic.cycle_odd
#print axioms Quartic.jordan_deriv
#print axioms Quartic.matrix_to_scalar

namespace Quartic
def delta (A : Mat) : ℝ := Real.sqrt ((A 0 0-A 1 1)^2+4*A 0 1*A 1 0)
def lam (A : Mat) : ℝ := (trace2 A+delta A)/2
def mu (A : Mat) : ℝ := (trace2 A-delta A)/2

theorem delta_sq (A : Mat) (h : NonnegMat A) :
    (delta A)^2=(A 0 0-A 1 1)^2+4*A 0 1*A 1 0 := by
  unfold delta
  rw [Real.sq_sqrt]
  exact add_nonneg (sq_nonneg _) (mul_nonneg (mul_nonneg (by norm_num) (h 0 1)) (h 1 0))

theorem lam_mu_sum (A : Mat) : trace2 A=lam A+mu A := by unfold lam mu; ring

theorem lam_mu_prod (A : Mat) (h : NonnegMat A) : det2 A=lam A*mu A := by
  have hd := delta_sq A h
  unfold lam mu trace2 det2
  nlinarith

theorem spectral_order (A : Mat) (h : NonnegMat A) :
    0 ≤ lam A ∧ -lam A ≤ mu A ∧ mu A ≤ lam A ∧
    ∀ i : Fin 2, mu A ≤ A i i ∧ A i i ≤ lam A := by
  have h0 := h 0 0
  have h1 := h 1 1
  have hx : 0 ≤ delta A := Real.sqrt_nonneg _
  have hs := delta_sq A h
  have hp : 0 ≤ A 0 1*A 1 0 := mul_nonneg (h 0 1) (h 1 0)
  have hb1 : A 0 0-A 1 1 ≤ delta A := by
    by_contra! hn
    nlinarith [sq_nonneg (delta A-(A 0 0-A 1 1)),
      mul_nonneg hx (by linarith : 0 ≤ A 0 0-A 1 1-delta A),
      mul_pos (show 0 < A 0 0-A 1 1-delta A by linarith) (show 0 < A 0 0-A 1 1-delta A by linarith)]
  have hb2 : A 1 1-A 0 0 ≤ delta A := by
    by_contra! hn
    nlinarith [sq_nonneg (delta A-(A 1 1-A 0 0)),
      mul_nonneg hx (by linarith : 0 ≤ A 1 1-A 0 0-delta A),
      mul_pos (show 0 < A 1 1-A 0 0-delta A by linarith) (show 0 < A 1 1-A 0 0-delta A by linarith)]
  refine ⟨?_,?_,?_,?_⟩
  · unfold lam trace2; linarith
  · unfold lam mu trace2; linarith
  · unfold lam mu; linarith
  · intro i
    fin_cases i
    · change mu A ≤ A 0 0 ∧ A 0 0 ≤ lam A
      unfold lam mu trace2
      constructor <;> linarith
    · change mu A ≤ A 1 1 ∧ A 1 1 ≤ lam A
      unfold lam mu trace2
      constructor <;> linarith

theorem scalar_to_matrix (p : Coeff) (hp : ScalarCone p) : MatrixCone p := by
  intro A hA i j
  let l := lam A
  let m := mu A
  obtain ⟨hl,hm,hml,hdiag⟩ := spectral_order A hA
  have ht : trace2 A=l+m := lam_mu_sum A
  have hd : det2 A=l*m := lam_mu_prod A hA
  have hval : value p m ≤ value p l := value_order_spectrum p hp l m hl hm hml
  by_cases hEq : l=m
  · have ht' : trace2 A=2*l := by rw [← hEq] at ht; linarith
    have hd' : det2 A=l^2 := by rw [← hEq] at hd; simpa [pow_two] using hd
    have H := repeated_interpolate p A l ht' hd'
    rw [H]
    by_cases hij : i=j
    · subst j
      have hh : A i i=l := by
        have H := hdiag i
        change m ≤ A i i ∧ A i i ≤ l at H
        rw [← hEq] at H
        exact le_antisymm H.2 H.1
      simp [hh]
      ring_nf
      exact value_nonnegative p hp l hl
    · simp [Matrix.one_apply_ne hij,Matrix.smul_apply]
      exact mul_nonneg (hp.2.2 l hl) (hA i j)
  · have hgap : 0 < l-m := sub_pos.mpr (lt_of_le_of_ne hml (Ne.symm hEq))
    have H := congrArg (fun B : Mat => B i j) (spectral_interpolate p A l m ht hd)
    simp only [Matrix.smul_apply,Matrix.add_apply,smul_eq_mul] at H
    apply nonneg_of_mul_nonneg_right _ hgap
    rw [H]
    by_cases hij : i=j
    · subst j
      rw [Matrix.one_apply_eq, mul_one]
      by_cases hm0 : 0 ≤ m
      · have hi := hdiag i
        have he : (value p l-value p m)*A i i+(l*value p m-m*value p l) =
            (A i i-m)*value p l+(l-A i i)*value p m := by ring
        rw [he]
        exact add_nonneg (mul_nonneg (sub_nonneg.mpr hi.1) (value_nonnegative p hp l hl))
          (mul_nonneg (sub_nonneg.mpr hi.2) (value_nonnegative p hp m hm0))
      · have hu : 0 < -m := by linarith
        have huL : -m ≤ l := by linarith
        have hs := scalar_spectral p hp (-m) l hu huL
        have he : 0 ≤ l*value p m-m*value p l := by
          rw [neg_neg] at hs
          linarith
        exact add_nonneg (mul_nonneg (sub_nonneg.mpr hval) (hA i i)) he
    · rw [Matrix.one_apply_ne hij,mul_zero,add_zero]
      exact mul_nonneg (sub_nonneg.mpr hval) (hA i j)

theorem matrix_scalar_iff (p : Coeff) : MatrixCone p ↔ ScalarCone p :=
  ⟨matrix_to_scalar p,scalar_to_matrix p⟩

theorem matrix_numeric (p : Coeff) :
    MatrixCone p ↔ Signs p ∧ (p 2 ≤ 0 ∨ (0 < p 2 ∧ 0 < p 4 ∧
      p 2^2/(4*p 4) ≤ p 0 ∧ 3*p 3*(critical p)^2+8*p 4*(critical p)^3 ≤ p 1)) :=
  (matrix_scalar_iff p).trans (scalar_numeric p)

end Quartic
#print axioms Quartic.delta_sq
#print axioms Quartic.lam_mu_sum
#print axioms Quartic.lam_mu_prod
#print axioms Quartic.spectral_order
#print axioms Quartic.scalar_to_matrix
#print axioms Quartic.matrix_scalar_iff
#print axioms Quartic.matrix_numeric
