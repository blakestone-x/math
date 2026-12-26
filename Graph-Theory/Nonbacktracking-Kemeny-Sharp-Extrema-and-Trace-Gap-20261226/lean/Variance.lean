import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

/-! Local estimates for the spanning-tree bound, for arbitrary real data
    satisfying the indicated inequalities. The network interpretation
    and summation over a random spanning tree remain on paper. -/
namespace MemoryWalk
noncomputable section

-- I,O are the two square sums at a through-vertex. Apply in both orders.
theorem through (d I O : ℝ) (hd : 3 ≤ d) (h : I ≤ (d-1)*O) :
    (I-O)/2 ≤ (1/2-1/d)*(I+O) := by
  have hp : 0 < d := by linarith
  apply le_of_mul_le_mul_left _ hp
  have eq : d * ((1/2-1/d)*(I+O)) = (d/2-1)*(I+O) := by
    field_simp
    ring
  rw [eq]
  linarith

-- A is alternative resistance and r is the link resistance.
theorem local_leverage (A r p d : ℝ) (ha : 0 ≤ A)
    (hr : 0 < r) (alt : r ≤ (d-1)*A) (prob : p*(A+r) = A) :
    1 ≤ d*p := by
  apply le_of_mul_le_mul_right _ (add_pos_of_nonneg_of_pos ha hr)
  linarith only [alt, congrArg (fun y : ℝ => d*y) prob]

theorem subdivided (w v q : ℝ) (hw : 1/6 ≤ w) (hu : w ≤ 1/2)
    (hv : 1/6 ≤ v) (ht : v ≤ 1/2) :
    q^2*(w^2+v^2) ≤ 5/8*q^2*(w+v)^2 := by
  have a : 0 ≤ 3*w-v := by linarith
  have b : 0 ≤ 3*v-w := by linarith
  have pos := mul_nonneg (sq_nonneg q) (mul_nonneg a b)
  linarith only [pos]

-- Clearing denominators for the bundle estimate and the tree charge.
theorem parallel (p d b : ℝ) (hd : 3 ≤ d) (hp : 1 ≤ d*p)
    (hb : 3*d*(d-1)*b = 4*d-6) :
    b+1/16 ≤ p+3*(1-p)/16 := by
  have h1 : 0 < d-1 := by linarith
  have h2 : 0 < d := by linarith
  apply le_of_mul_le_mul_left _ (mul_pos h2 h1)
  have h3 := mul_nonneg (le_of_lt h1) (sub_nonneg.mpr hp)
  linarith only [h3, hb, sq_nonneg (12*d-31)]

theorem tree_charge (d b w e : ℝ) (hd : 3 ≤ d)
    (hb : 3*d*(d-1)*b = 4*d-6) (hw : d*w = d/2-1) :
    b*((d-e)/2) = w + ((d-e)/2-d*w)/3 + (1/3-b)*(e-1)/2 := by
  have pos : 0 < d := by linarith
  apply mul_left_cancel₀ (ne_of_gt pos)
  linarith only [hb, hw, congrArg (fun y : ℝ => d*y) hw]

end
#print axioms through
#print axioms local_leverage
#print axioms subdivided
#print axioms parallel
#print axioms tree_charge
end MemoryWalk
