import Mathlib.Analysis.Convex.Hull
import Mathlib.LinearAlgebra.Vandermonde
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic

namespace TverbergD5
open Finset
open scoped BigOperators

def coeff (j k : Fin 6) : ℤ :=
  if j.val = 0 then (if k.val = 0 then 1656 else if k.val = 1 then -6865 else if k.val = 2 then -12796 else if k.val = 3 then 7994 else if k.val = 4 then 6956 else -2165) else
  if j.val = 1 then (if k.val = 0 then 2697 else if k.val = 1 then -10042 else if k.val = 2 then -26218 else if k.val = 3 then 1600 else if k.val = 4 then 14541 else 2698) else
  if j.val = 2 then (if k.val = 0 then 12134 else if k.val = 1 then -66543 else if k.val = 2 then -15376 else if k.val = 3 then 76534 else if k.val = 4 then 938 else -16923) else
  if j.val = 3 then (if k.val = 0 then -25578 else if k.val = 1 then -8813 else if k.val = 2 then 73796 else if k.val = 3 then 24714 else if k.val = 4 then -25906 else -5865) else
  if j.val = 4 then (if k.val = 0 then -14990 else if k.val = 1 then 76662 else if k.val = 2 then 48620 else if k.val = 3 then -66360 else if k.val = 4 then -18454 else 8754) else
  (if k.val = 0 then 24081 else if k.val = 1 then 15601 else if k.val = 2 then -68026 else if k.val = 3 then -44482 else if k.val = 4 then 21925 else 13501)
def num : Fin 44 → ℤ := ![-4786000,-4785999,-4785998,-4785997,-1938000,-1937999,-1937998,-1937997,-1937996,-1346000,-1345999,-1345998,-1345997,-1345996,-1040000,-1039999,-1039998,-640000,-639999,-639998,-639997,-639996,181000,181001,181002,181003,181004,635000,635001,635002,1302000,1302001,1302002,1302003,1302004,1676000,1676001,1676002,1676003,1676004,3626000,3626001,3626002,4128000]
def qparam (i : Fin 44) : ℚ := (num i : ℚ)/1000000
def color (i : Fin 44) : Fin 6 := ⟨i.val%6,by omega⟩
def qeval (j : Fin 6) (u : ℚ) : ℚ :=
  (coeff j 0 : ℚ)*u^0 + (coeff j 1 : ℚ)*u^1 + (coeff j 2 : ℚ)*u^2 + (coeff j 3 : ℚ)*u^3 + (coeff j 4 : ℚ)*u^4 + (coeff j 5 : ℚ)*u^5

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem coeff_zero : ∀ k : Fin 6, ∑ j : Fin 6, coeff j k = 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem assigned_pos : ∀ i : Fin 44, 0 < qeval (color i) (qparam i) := by
  intro i; fin_cases i <;> norm_num [qeval,color,qparam,num,coeff]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem num_ordered : ∀ i j : Fin 44, i<j → num i<num j := by decide

theorem qparam_ordered : StrictMono qparam := by
  intro i j hij
  have h := num_ordered i j hij
  unfold qparam
  apply div_lt_div_of_pos_right _ (by norm_num)
  exact_mod_cast h

def gamma (u : ℝ) : Fin 5 → ℝ := fun i => u^(i.val+1)

def affineF (j : Fin 6) (x : Fin 5 → ℝ) : ℝ :=
  (coeff j 0 : ℝ) + ∑ k : Fin 5, (coeff j k.succ : ℝ)*x k

theorem affine_eval (j : Fin 6) (u : ℚ) :
    affineF j (gamma (u : ℝ)) = (qeval j u : ℝ) := by
  unfold affineF gamma qeval
  push_cast
  simp [Fin.sum_univ_succ]
  ring

theorem affine_sum_zero (x : Fin 5 → ℝ) : ∑ j : Fin 6, affineF j x = 0 := by
  unfold affineF
  rw [sum_add_distrib,sum_comm]
  have hs (k : Fin 6) : ∑ j : Fin 6, (coeff j k : ℝ) = 0 := by
    exact_mod_cast coeff_zero k
  simp_rw [←sum_mul,hs,zero_mul,sum_const_zero,add_zero]

theorem affine_combo (j : Fin 6) (x y : Fin 5 → ℝ) (a b : ℝ) (hab : a+b=1) :
    affineF j (a • x + b • y) = a*affineF j x + b*affineF j y := by
  unfold affineF
  simp only [Pi.add_apply,Pi.smul_apply,smul_eq_mul,mul_add,sum_add_distrib]
  have h1 : ∑ k : Fin 5, (coeff j k.succ : ℝ)*(a*x k) = a*(∑ k : Fin 5, (coeff j k.succ : ℝ)*x k) := by
    rw [mul_sum]; apply sum_congr rfl; intro k _; ring
  have h2 : ∑ k : Fin 5, (coeff j k.succ : ℝ)*(b*y k) = b*(∑ k : Fin 5, (coeff j k.succ : ℝ)*y k) := by
    rw [mul_sum]; apply sum_congr rfl; intro k _; ring
  rw [h1,h2]
  have hc := congrArg (fun z : ℝ => z * (coeff j 0 : ℝ)) hab
  linear_combination -hc

theorem positive_halfspace (j : Fin 6) : Convex ℝ {x : Fin 5 → ℝ | 0 < affineF j x} := by
  intro x hx y hy a b ha hb hab
  change 0 < affineF j x at hx
  change 0 < affineF j y at hy
  change 0 < affineF j (a • x + b • y)
  rw [affine_combo j x y a b hab]
  by_cases h : a=0
  · have h' : b=1 := by linarith
    simp [h,h',hy]
  · have hp := mul_pos (lt_of_le_of_ne ha (Ne.symm h)) hx
    have hn := mul_nonneg hb hy.le
    linarith

def points (j : Fin 6) : Set (Fin 5 → ℝ) :=
  {x | ∃ i : Fin 44, color i = j ∧ x = gamma (qparam i : ℝ)}

theorem points_positive (j : Fin 6) : points j ⊆ {x : Fin 5 → ℝ | 0 < affineF j x} := by
  rintro x ⟨i,rfl,rfl⟩
  change 0 < affineF (color i) (gamma (qparam i : ℝ))
  rw [affine_eval]
  exact_mod_cast assigned_pos i

theorem separated_hulls : ¬ ∃ x : Fin 5 → ℝ, ∀ j : Fin 6, x ∈ convexHull ℝ (points j) := by
  rintro ⟨x,hx⟩
  have hp (j : Fin 6) : 0 < affineF j x := convexHull_min (points_positive j) (positive_halfspace j) (hx j)
  have hh : 0 < ∑ j : Fin 6, affineF j x := sum_pos (fun j _ => hp j) univ_nonempty
  rw [affine_sum_zero] at hh
  exact (lt_irrefl 0 hh)

theorem orientation (f : Fin 6 → Fin 44) (hf : StrictMono f) :
    0 < Matrix.det (Matrix.vandermonde (fun i => (qparam (f i) : ℝ))) := by
  rw [Matrix.det_vandermonde]
  apply prod_pos
  intro j hj
  apply prod_pos
  intro i hi
  have hij : j < i := by simpa using hi
  exact sub_pos.mpr (by exact_mod_cast qparam_ordered (hf hij))

theorem literal_counterexample : ∃ p : Fin 44 → ℝ,
    StrictMono p ∧ (∀ f : Fin 6 → Fin 44, StrictMono f → 0 < Matrix.det (Matrix.vandermonde (p ∘ f))) ∧
    ¬ ∃ x : Fin 5 → ℝ, ∀ j : Fin 6, x ∈ convexHull ℝ {v | ∃ i : Fin 44, color i = j ∧ v = gamma (p i)} := by
  refine ⟨fun i => (qparam i : ℝ),?_,?_,separated_hulls⟩
  · intro i j h
    change (qparam i : ℝ) < (qparam j : ℝ)
    exact_mod_cast qparam_ordered h
  · exact orientation

#print axioms coeff
#print axioms num
#print axioms qparam
#print axioms color
#print axioms qeval
#print axioms coeff_zero
#print axioms assigned_pos
#print axioms num_ordered
#print axioms qparam_ordered
#print axioms gamma
#print axioms affineF
#print axioms affine_eval
#print axioms affine_sum_zero
#print axioms affine_combo
#print axioms positive_halfspace
#print axioms points
#print axioms points_positive
#print axioms separated_hulls
#print axioms orientation
#print axioms literal_counterexample

end TverbergD5
