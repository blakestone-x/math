import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic

namespace HammingColor
open Finset
noncomputable section
def avg {q n : ℕ} (F : (Fin n → Fin q) → ℝ) : ℝ :=
  (∑ c,F c)/(q:ℝ)^n

def center {q : ℕ} (j x : Fin q) : ℝ :=
  (if x=j then 1 else 0)-(q:ℝ)⁻¹

def score {q n : ℕ} (j : Fin q) (w : Fin n → ℝ) (c : Fin n→Fin q) : ℝ :=
  ∑ i,w i*center j (c i)

theorem sum_center {q : ℕ} (j : Fin q) :
    (∑ x,center j x)=0 := by
  have hq : (q:ℝ) ≠ 0 := by exact_mod_cast (show q≠0 by have := j.isLt; omega)
  simp [center,Finset.sum_sub_distrib,hq]

theorem sum_center_sq {q : ℕ} (j : Fin q) :
    (∑ x,center j x ^ 2)=1-(q:ℝ)⁻¹ := by
  have hq : (q:ℝ) ≠ 0 := by exact_mod_cast (show q≠0 by have := j.isLt; omega)
  have he (x : Fin q) : center j x ^ 2 =
      (if x=j then 1 else 0)*(1-2*(q:ℝ)⁻¹)+((q:ℝ)⁻¹)^2 := by
    by_cases hx:x=j
    · simp [center,hx]; ring
    · simp [center,hx]
  simp_rw [he]
  rw [Finset.sum_add_distrib,←Finset.sum_mul]
  simp
  field_simp
  ring

theorem avg_succ {q n : ℕ} (F : (Fin (n+1)→Fin q)→ℝ) (_hq:0<q) :
    avg F=(∑ x:Fin q, avg (fun c:Fin n→Fin q=>F (Fin.cons x c)))/(q:ℝ) := by
  unfold avg
  rw [←(Fin.consEquiv (fun _ : Fin (n+1)=>Fin q)).sum_comp]
  rw [Fintype.sum_prod_type]
  change (∑ x:Fin q,∑ y:Fin n→Fin q,F (Fin.cons x y))/(q:ℝ)^(n+1) = _
  rw [←Finset.sum_div,pow_succ]
  ring

theorem score_succ {q n : ℕ} (j x : Fin q) (w : Fin (n+1)→ℝ) (c : Fin n→Fin q) :
    score j w (Fin.cons x c)=w 0*center j x+score j (fun i=>w i.succ) c := by
  simp [score,Fin.sum_univ_succ]

theorem avg_const {q n : ℕ} (hq : 0<q) (r : ℝ) :
    avg (fun _ : Fin n→Fin q=>r)=r := by
  have hq' : (q:ℝ) ≠ 0 := by positivity
  simp [avg,hq',mul_div_cancel_left₀]

theorem avg_add {q n : ℕ} (F G : (Fin n→Fin q)→ℝ) :
    avg (fun c=>F c+G c)=avg F+avg G := by
  simp [avg,Finset.sum_add_distrib,add_div]

theorem avg_mul_left {q n : ℕ} (F : (Fin n→Fin q)→ℝ) (r : ℝ) :
    avg (fun c=>r*F c)=r*avg F := by
  simp [avg,←Finset.mul_sum,mul_div_assoc]

theorem score_mean {q n : ℕ} (j : Fin q) (w : Fin n→ℝ) :
    avg (score j w)=0 := by
  have hq : 0<q := by have := j.isLt; omega
  induction n with
  | zero => simp [avg,score]
  | succ n ih =>
    rw [avg_succ _ hq]
    have he (x : Fin q) : avg (fun c : Fin n→Fin q=>score j w (Fin.cons x c)) = w 0*center j x := by
      simp_rw [score_succ]
      rw [avg_add,avg_const hq,ih,add_zero]
    simp_rw [he]
    rw [←Finset.mul_sum,sum_center,mul_zero,zero_div]

theorem score_second {q n : ℕ} (j : Fin q) (w : Fin n→ℝ) :
    avg (fun c=>score j w c^2) = ((q:ℝ)-1)/(q:ℝ)^2 * ∑ i,w i^2 := by
  have hq : 0<q := by have := j.isLt; omega
  have hq' : (q:ℝ)≠0 := by positivity
  induction n with
  | zero => simp [avg,score]
  | succ n ih =>
    rw [avg_succ _ hq]
    have he (x : Fin q) : avg (fun c : Fin n→Fin q=>score j w (Fin.cons x c)^2) =
       (w 0)^2*center j x^2 + ((q:ℝ)-1)/(q:ℝ)^2 * ∑ i:Fin n,w i.succ^2 := by
      simp_rw [score_succ]
      have hfun (c : Fin n→Fin q) :
        (w 0*center j x+score j (fun i=>w i.succ) c)^2 =
          (w 0)^2*center j x^2+(2*w 0*center j x)*score j (fun i=>w i.succ) c+
             score j (fun i=>w i.succ) c^2 := by ring
      simp_rw [hfun]
      rw [avg_add,avg_add,avg_const hq,avg_mul_left,score_mean,mul_zero,add_zero,ih]
    simp_rw [he]
    rw [Finset.sum_add_distrib,←Finset.mul_sum,sum_center_sq,Finset.sum_const,
      Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,Fin.sum_univ_succ]
    field_simp

theorem score_second_le {q n : ℕ} (j : Fin q) (w : Fin n→ℝ) (L : ℝ)
    (hw : ∀ i,0≤w i) (hL : ∀ i,w i≤L) (hs : (∑ i,w i)=1) :
    avg (fun c=>score j w c^2) ≤ ((q:ℝ)-1)/(q:ℝ)^2*L := by
  have hq1 : 1≤(q:ℝ) := by exact_mod_cast (show 1≤q by have := j.isLt; omega)
  rw [score_second]
  apply mul_le_mul_of_nonneg_left _ (div_nonneg (by linarith) (sq_nonneg _))
  calc
    ∑ i,w i^2 ≤ ∑ i,L*w i := by
      apply Finset.sum_le_sum
      intro i hi
      nlinarith [mul_le_mul_of_nonneg_right (hL i) (hw i)]
    _ = L := by rw [←Finset.mul_sum,hs,mul_one]

theorem finite_color_chebyshev {q n : ℕ} (j : Fin q) (w : Fin n→ℝ)
    (t : ℝ) (ht:0<t) :
    avg (fun c=>if t < abs (score j w c) then 1 else 0) ≤
      (((q:ℝ)-1)/(q:ℝ)^2 * ∑ i,w i^2)/t^2 := by
  have hq : 0<q := by have := j.isLt; omega
  have hq' : 0<(q:ℝ)^n := by exact pow_pos (by exact_mod_cast hq) _
  have ht' : 0<t^2 := sq_pos_of_pos ht
  rw [←score_second j w]
  unfold avg
  rw [div_div, mul_comm ((q:ℝ)^n) (t^2), ←div_div]
  apply (div_le_div_iff_of_pos_right hq').2
  apply (le_div_iff₀ ht').2
  rw [Finset.sum_mul]
  apply Finset.sum_le_sum
  intro c _
  split_ifs with h
  · rw [one_mul]
    nlinarith [sq_abs (score j w c),abs_nonneg (score j w c)]
  · simp [sq_nonneg]

-- Ordered-pair identity is twice the unoriented-edge energy in (P1).
theorem weighted_alignment {I : Type*} [Fintype I] (W : I→I→ℝ) (a : ℝ)
    (hSym : ∀ i j,W i j=W j i) (hRow : ∀ i,∑ j,W i j=a) (x : I→ℝ) :
    (∑ i,∑ j,W i j*x i*x j) =
      a*(∑ i,x i^2)-(1/2:ℝ)*(∑ i,∑ j,W i j*(x i-x j)^2) := by
  have hrow : (∑ i,∑ j,W i j*x i^2)=a*(∑ i,x i^2) := by
    simp_rw [←Finset.sum_mul,hRow]
    rw [←Finset.mul_sum]
  have hcol : (∑ i,∑ j,W i j*x j^2)=a*(∑ i,x i^2) := by
    rw [Finset.sum_comm]
    simp_rw [show ∀ i j,W j i=W i j from fun i j=>hSym j i]
    exact hrow
  have hey (i j : I) : W i j*(x i-x j)^2=
     W i j*x i^2+W i j*x j^2-2*(W i j*x i*x j) := by ring
  simp_rw [hey,Finset.sum_sub_distrib,Finset.sum_add_distrib,←Finset.mul_sum,hrow,hcol]
  ring

theorem weighted_alignment_vector {I K : Type*} [Fintype I] [Fintype K]
    (W : I→I→ℝ) (a : ℝ) (hSym : ∀ i j,W i j=W j i)
    (hRow : ∀ i,∑ j,W i j=a) (x : I→K→ℝ) :
    (∑ k,∑ i,∑ j,W i j*x i k*x j k) =
      a*(∑ k,∑ i,x i k^2)-(1/2:ℝ)*(∑ k,∑ i,∑ j,W i j*(x i k-x j k)^2) := by
  simp_rw [weighted_alignment W a hSym hRow]
  rw [Finset.sum_sub_distrib,←Finset.mul_sum,←Finset.mul_sum]

-- Critical one-large eigenvalue profile; use real q>2 in this scalar calculation.
def zStar (q : ℝ) := (q-2)/(q-1)
def aCrit (q : ℝ) := 2*(q-1)/(q-2)*Real.log (q-1)
def gapEntropy (q z : ℝ) :=
  ((1+(q-1)*z)/q)*Real.log (1+(q-1)*z)+
  ((q-1)*(1-z)/q)*Real.log (1-z)
def gapSquare (q z : ℝ) :=
  ((1+(q-1)*z)/q)^2+(q-1)*((1-z)/q)^2-1/q
def ell (q z : ℝ) := Real.log ((1+(q-1)*z)/(1-z))

theorem star_props {q : ℝ} (hq:2<q) :
    0<zStar q ∧ zStar q<1 ∧
    1+(q-1)*zStar q=q-1 ∧ 1-zStar q=1/(q-1) := by
  have hd : 0<q-1 := by linarith
  unfold zStar
  refine ⟨div_pos (by linarith) hd,(div_lt_iff₀ hd).2 (by linarith),?_,?_⟩ <;>
    field_simp <;> ring

theorem star_stationary {q : ℝ} (hq:2<q) :
    aCrit q*zStar q=ell q (zStar q) := by
  obtain ⟨_,_,hx,hy⟩ := star_props hq
  have hd : q-1≠0 := by linarith
  rw [ell,hx,hy,div_div_eq_mul_div,div_one,Real.log_mul hd hd]
  unfold aCrit zStar
  field_simp [show q-2≠0 by linarith]
  ring

theorem star_entropy {q : ℝ} (hq:2<q) :
    gapEntropy q (zStar q)=(q-2)/q*Real.log (q-1) := by
  obtain ⟨_,_,hx,hy⟩ := star_props hq
  have hd : q-1≠0 := by linarith
  rw [gapEntropy,hx,hy,one_div,Real.log_inv]
  field_simp
  ring

theorem square_excess {q z : ℝ} (hq:0<q) :
    gapSquare q z=(q-1)/q*z^2 := by
  unfold gapSquare
  field_simp
  ring

theorem star_square {q : ℝ} (hq:2<q) :
    gapSquare q (zStar q)=(q-2)^2/(q*(q-1)) := by
  rw [square_excess (by linarith)]
  unfold zStar
  field_simp

theorem star_tie {q : ℝ} (hq:2<q) :
    aCrit q/2*gapSquare q (zStar q)-gapEntropy q (zStar q)=0 := by
  rw [star_square hq,star_entropy hq]
  unfold aCrit
  field_simp [show q-1≠0 by linarith,show q-2≠0 by linarith,show q≠0 by linarith]
  ring

theorem strict_log_bound {x : ℝ} (hx:1<x) :
    2*Real.log x < x-x⁻¹ := by
  let f := fun y:ℝ=>y-y⁻¹-2*Real.log y
  have hD : Convex ℝ (Set.Ici (1:ℝ)) := convex_Ici _
  have hc : ContinuousOn f (Set.Ici 1) := by
    intro y hy
    have hy0 : y≠0 := by exact ne_of_gt (lt_of_lt_of_le zero_lt_one hy)
    exact ((continuousAt_id.sub (continuousAt_id.inv₀ hy0)).sub
      (continuousAt_const.mul (Real.continuousAt_log hy0))).continuousWithinAt
  have hd : ∀ y ∈ interior (Set.Ici (1:ℝ)), 0<deriv f y := by
    intro y hy
    rw [interior_Ici] at hy
    have hy1 : 1<y := hy
    have hy0 : y≠0 := by linarith
    have hh : HasDerivAt f (1-(-y⁻¹^2)-2*y⁻¹) y := by
      exact ((hasDerivAt_id y).sub ((hasDerivAt_id y).inv hy0)).sub
        ((Real.hasDerivAt_log hy0).const_mul 2) |>.congr_deriv (by simp only [id_eq]; ring)
    rw [hh.deriv]
    field_simp
    nlinarith [sq_pos_of_ne_zero (show y-1≠0 by linarith)]
  have hm:=strictMonoOn_of_deriv_pos hD hc hd
  have h := hm (show (1:ℝ)∈Set.Ici 1 from Set.mem_Ici.mpr le_rfl) (show x∈Set.Ici 1 from Set.mem_Ici.mpr hx.le) hx
  change f 1<f x at h
  simp [f] at h
  linarith

theorem star_upper_branch {q : ℝ} (hq:2<q) :
    0<q*(q-2)/(q-1)-2*Real.log (q-1) := by
  have h:=strict_log_bound (x:=q-1) (by linarith)
  have he : q*(q-2)/(q-1)=(q-1)-(q-1)⁻¹ := by field_simp; ring
  rw [he]
  linarith

#print axioms sum_center
#print axioms sum_center_sq
#print axioms avg_succ
#print axioms score_succ
#print axioms avg_const
#print axioms avg_add
#print axioms avg_mul_left
#print axioms score_mean
#print axioms score_second
#print axioms score_second_le
#print axioms finite_color_chebyshev
#print axioms weighted_alignment
#print axioms weighted_alignment_vector
#print axioms star_props
#print axioms star_stationary
#print axioms star_entropy
#print axioms square_excess
#print axioms star_square
#print axioms star_tie
#print axioms strict_log_bound
#print axioms star_upper_branch

end
end HammingColor
