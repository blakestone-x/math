import Mathlib.Data.Real.Sqrt
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic
open scoped BigOperators
namespace Mallows
def Z (q : ℝ) := 1+2*q+2*q^2+q^3
noncomputable def p (q : ℝ) := Real.sqrt ((1+2*q)/Z q)
noncomputable def u (q : ℝ) := 1/(1+2*q)
noncomputable def v (q : ℝ) := (q^3*p q^2-(1-p q)^2)/(2*(1-p q)*(1+2*q))
noncomputable def w (q : ℝ) := q/(1+2*q)-v q
theorem Zpos {q : ℝ} (hq : 0<q) : 0 < Z q := by
  unfold Z
  positivity
theorem p_pos {q : ℝ} (hq : 0<q) : 0<p q := by
  unfold p; exact Real.sqrt_pos.2 (div_pos (by positivity) (Zpos hq))
theorem p_sq {q : ℝ} (hq : 0<q) : p q^2=(1+2*q)/Z q := by
  unfold p; exact Real.sq_sqrt (div_nonneg (by positivity) (Zpos hq).le)
theorem p_lt_one {q : ℝ} (hq : 0<q) : p q<1 := by
  have hp := p_pos hq
  have hsq := p_sq hq
  have h : p q^2 < 1 := by
    rw [hsq, div_lt_one (Zpos hq)]
    unfold Z
    nlinarith [sq_pos_of_pos hq, pow_pos hq 3]
  nlinarith
theorem p_gap_identity {q : ℝ} (hq : 0<q) :
    (1-p q)*(1+p q)*Z q = q^2*(2+q) := by
  have h := p_sq hq
  have he := (eq_div_iff (Zpos hq).ne').1 h
  unfold Z at *
  linear_combination -he
theorem p_gap {q : ℝ} (hq : 0<q) (hq1 : q≤1) : (1-p q)^2 ≤ q^3*p q^2 := by
  have hp := p_pos hq
  have hp1 := p_lt_one hq
  have h := p_sq hq
  have he := (eq_div_iff (Zpos hq).ne').1 h
  have hsq : (1-p q) ≤ q^2*p q := by
    have H : (p q*(1+q^2))^2 ≥ 1 := by
      rw [mul_pow, h]
      rw [div_mul_eq_mul_div]
      apply (le_div_iff₀ (Zpos hq)).2
      unfold Z
      nlinarith [pow_nonneg hq.le 4, pow_nonneg hq.le 5, sq_nonneg q]
    have Hpos : 0 ≤ p q*(1+q^2) := by positivity
    nlinarith
  have hm := mul_le_mul hsq hsq (sub_nonneg.mpr hp1.le) (by positivity : 0≤q^2*p q)
  have hq4 := mul_le_mul_of_nonneg_left hq1 (by positivity : 0≤q^3*p q^2)
  nlinarith
theorem v_nonneg {q : ℝ} (hq : 0<q) (hq1 : q≤1) : 0≤v q := by
  unfold v
  apply div_nonneg (sub_nonneg.mpr (p_gap hq hq1))
  have hp := p_lt_one hq
  exact mul_nonneg (mul_nonneg (by norm_num) (sub_nonneg.mpr hp.le)) (by positivity)
theorem v_upper {q : ℝ} (hq : 0<q) (hq1 : q≤1) : v q≤q/(1+2*q) := by
  have hp := p_pos hq
  have hp1 := p_lt_one hq
  have hs := (eq_div_iff (Zpos hq).ne').1 (p_sq hq)
  have hg := p_gap_identity hq
  have hbound : q^3*p q^2≤2*q*(1-p q) := by
    have hx : q^3*p q^2*(2+q)=q*(1+2*q)*(1-p q)*(1+p q) := by
      apply (mul_left_cancel₀ (Zpos hq).ne')
      linear_combination (q^3*(2+q))*hs - (q*(1+2*q))*hg
    have h1 : q*(1+2*q)≤q*(2+q) := mul_le_mul_of_nonneg_left (by linarith) hq.le
    have h2 : q*(1+2*q)*(1-p q)≤q*(2+q)*(1-p q) :=
      mul_le_mul_of_nonneg_right h1 (sub_nonneg.mpr hp1.le)
    have h3 := mul_le_mul h2 (show 1+p q≤2 by linarith)
      (show 0≤1+p q by positivity) (show 0≤q*(2+q)*(1-p q) by exact mul_nonneg (by positivity) (sub_nonneg.mpr hp1.le))
    apply (le_of_mul_le_mul_right _ (by positivity : 0<2+q))
    rw [hx]
    linarith
  unfold v
  rw [div_le_div_iff₀ (by exact mul_pos (mul_pos (by norm_num) (sub_pos.mpr hp1)) (by positivity)) (by positivity)]
  have h4 := mul_le_mul_of_nonneg_right hbound (show 0≤1+2*q by positivity)
  nlinarith [mul_nonneg (sq_nonneg (1-p q)) (show 0≤1+2*q by positivity)]
theorem w_nonneg {q : ℝ} (hq : 0<q) (hq1 : q≤1) : 0≤w q :=
  sub_nonneg.mpr (v_upper hq hq1)

def score1 (i : Fin 2) : ℤ := if i=0 then -2 else 4
def score2 (i : Fin 5) : ℤ := ![-5,-3,0,3,5] i
def score3 (i : Fin 2) : ℤ := if i=0 then -4 else 2
noncomputable def mass1 (q : ℝ) (i : Fin 2) : ℝ := if i=0 then p q else 1-p q
noncomputable def mass2 (q : ℝ) (i : Fin 5) : ℝ := ![w q,v q,u q,v q,w q] i
noncomputable def mass3 (q : ℝ) (i : Fin 2) : ℝ := if i=0 then 1-p q else p q
def score (i : Fin 2) (j : Fin 5) (k : Fin 2) (label : Fin 3) : ℤ :=
  ![score1 i,score2 j,score3 k] label
noncomputable def event (q : ℝ) (a b c : Fin 3) :=
  ∑ i : Fin 2, ∑ j : Fin 5, ∑ k : Fin 2,
    if score i j k a < score i j k b ∧ score i j k b < score i j k c
    then mass1 q i*mass2 q j*mass3 q k else 0
theorem tie_free (i : Fin 2) (j : Fin 5) (k : Fin 2) : Function.Injective (score i j k) := by
  fin_cases i <;> fin_cases j <;> fin_cases k <;> decide
theorem masses_nonnegative {q : ℝ} (hq : 0<q) (hq1 : q≤1) :
    (∀ i, 0≤mass1 q i) ∧ (∀ i, 0≤mass2 q i) ∧ (∀ i, 0≤mass3 q i) := by
  have hp := p_pos hq
  have hp1 := p_lt_one hq
  have hv := v_nonneg hq hq1
  have hw := w_nonneg hq hq1
  have hu : 0≤u q := by unfold u; positivity
  refine ⟨?_,?_,?_⟩
  · intro i; fin_cases i <;> simp [mass1] <;> linarith
  · intro i; fin_cases i <;> simp [mass2] <;> assumption
  · intro i; fin_cases i <;> simp [mass3] <;> linarith
theorem masses_total {q : ℝ} (hq : 0<q) :
    (∑ i : Fin 2, mass1 q i)=1 ∧ (∑ i : Fin 5, mass2 q i)=1 ∧
    (∑ i : Fin 2, mass3 q i)=1 := by
  simp [Fin.sum_univ_succ,mass1,mass2,mass3]
  unfold w u
  field_simp
  ring
theorem events_expand (q : ℝ) :
    event q 0 1 2=p q^2*u q ∧
    event q 0 2 1=p q^2*(w q+v q) ∧
    event q 1 0 2=p q^2*(w q+v q) ∧
    event q 2 1 0=2*(1-p q)*v q+(1-p q)^2*u q ∧
    event q 1 2 0=event q 2 0 1 ∧
    event q 0 1 2+event q 0 2 1+event q 1 0 2+event q 2 1 0+
      event q 1 2 0+event q 2 0 1 =
      2*w q+2*v q+u q := by
  simp [event,Fin.sum_univ_succ,score,score1,score2,score3,mass1,mass2,mass3]
  repeat
    first | constructor | ring | rfl
theorem exact_three {q : ℝ} (hq : 0<q) (hq1 : q≤1) :
    (∀ i, 0≤mass1 q i) ∧ (∀ i, 0≤mass2 q i) ∧ (∀ i, 0≤mass3 q i) ∧
    (∑ i : Fin 2, mass1 q i)=1 ∧ (∑ i : Fin 5, mass2 q i)=1 ∧
    (∑ i : Fin 2, mass3 q i)=1 ∧
    (∀ i j k, Function.Injective (score i j k)) ∧
    event q 0 1 2=1/Z q ∧ event q 0 2 1=q/Z q ∧ event q 1 0 2=q/Z q ∧
    event q 1 2 0=q^2/Z q ∧ event q 2 0 1=q^2/Z q ∧ event q 2 1 0=q^3/Z q := by
  obtain ⟨h1,h2,h3⟩ := masses_nonnegative hq hq1
  obtain ⟨ht1,ht2,ht3⟩ := masses_total hq
  obtain ⟨e1,e2,e3,e6,eq45,etot⟩ := events_expand q
  have hZ := (Zpos hq).ne'
  have hp1 : 1-p q ≠ 0 := sub_ne_zero.mpr (p_lt_one hq).ne'
  have hq2 : 1+2*q ≠ 0 := by positivity
  have e1' : event q 0 1 2=1/Z q := by
    rw [e1,p_sq hq]; unfold u; field_simp
  have e2' : event q 0 2 1=q/Z q := by
    rw [e2,p_sq hq]; unfold w; field_simp; ring
  have e3' : event q 1 0 2=q/Z q := by rw [e3,← e2,e2']
  have e6' : event q 2 1 0=q^3/Z q := by
    rw [e6]
    calc
      _ = q^3*p q^2*u q := by unfold v u; field_simp; ring
      _ = q^3/Z q := by rw [p_sq hq]; unfold u; field_simp
  have mt : 2*w q+2*v q+u q=1 := by
    unfold w u
    field_simp; ring
  rw [e1',e2',e3',e6',mt,←eq45] at etot
  have e4' : event q 1 2 0=q^2/Z q := by
    apply (eq_div_iff hZ).2
    have h := congrArg (fun x : ℝ => x * Z q) etot
    field_simp at h
    unfold Z at h ⊢
    linear_combination h/2
  exact ⟨h1,h2,h3,ht1,ht2,ht3,tie_free,e1',e2',e3',e4',eq45 ▸ e4',e6'⟩
end Mallows

#print axioms Mallows.Zpos
#print axioms Mallows.p_pos
#print axioms Mallows.p_sq
#print axioms Mallows.p_lt_one
#print axioms Mallows.p_gap_identity
#print axioms Mallows.p_gap
#print axioms Mallows.v_nonneg
#print axioms Mallows.v_upper
#print axioms Mallows.w_nonneg
#print axioms Mallows.tie_free
#print axioms Mallows.masses_nonnegative
#print axioms Mallows.masses_total
#print axioms Mallows.events_expand
#print axioms Mallows.exact_three
