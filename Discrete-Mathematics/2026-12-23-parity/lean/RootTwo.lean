import Threshold
import Mathlib.Analysis.Real.Sqrt
/-! The lower limit in the equivalent all-large-degrees formulation.
No uniform choice of the degree threshold in c is asserted. -/
namespace Parity
open Lewis
set_option maxHeartbeats 1000000

theorem below (c : ℝ) (h : c < Real.sqrt 2 - 1) :
    ∃ a b : ℕ, 0 < b ∧ (a+b)^2 < 2*b^2 ∧ c*b ≤ a := by
  let t := max c 0
  have h₀ : 0 ≤ t := le_max_right _ _
  have lt : t < Real.sqrt 2 - 1 := by
    have h1 : (1:ℝ) < Real.sqrt 2 := (Real.lt_sqrt (by norm_num)).mpr (by norm_num)
    exact max_lt h (by linarith)
  let e := Real.sqrt 2 - 1 - t
  have pe : 0 < e := sub_pos.mpr lt
  obtain ⟨b,hb⟩ := exists_nat_gt (1/e)
  have pb : 0 < (b:ℝ) := lt_trans (by positivity) hb
  have he := (div_lt_iff₀ pe).mp hb
  let a := ⌊t*(b:ℝ)⌋₊+1
  have up : (a:ℝ) ≤ t*(b:ℝ)+1 := by
    unfold a
    rw [Nat.cast_add,Nat.cast_one]
    exact add_le_add_left (Nat.floor_le (mul_nonneg h₀ pb.le)) _
  have down : t*(b:ℝ) < (a:ℝ) := by
    unfold a
    rw [Nat.cast_add,Nat.cast_one]
    exact Nat.lt_floor_add_one _
  refine ⟨a,b,Nat.cast_pos.mp pb,?_,(mul_le_mul_of_nonneg_right (le_max_left _ _) pb.le).trans down.le⟩
  have ab : (a:ℝ)+b < Real.sqrt 2*b := by unfold e at he;nlinarith
  have hsq : ((a:ℝ)+b)^2 < 2*b^2 := by
    calc
      _ < (Real.sqrt 2*b)^2 := by gcongr
      _ = _ := by rw [mul_pow, Real.sq_sqrt (by norm_num)]
  exact_mod_cast hsq

theorem sqrt_two_sub_one (c : ℝ) (hc : c < Real.sqrt 2 - 1) :
    ∃ D₀ : ℕ, ∀ D ≥ D₀, ∃ N : ℕ, c * (D : ℝ)^2 < (N : ℝ) ∧ ExactTwo N D := by
  obtain ⟨a,b,hb,ha,le⟩ := below c hc
  obtain ⟨D₀,g⟩ := rational a b hb ha
  refine ⟨D₀,fun D hd => ?_⟩
  obtain ⟨N,hN,graph⟩ := g D hd
  refine ⟨N,?_,graph⟩
  apply lt_of_mul_lt_mul_left _ (Nat.cast_nonneg b)
  calc
    _ = c*b*(D:ℝ)^2 := by ring
    _ ≤ (a:ℝ)*D^2 := mul_le_mul_of_nonneg_right le (sq_nonneg _)
    _ < b*(N:ℝ) := by exact_mod_cast hN

#print axioms sqrt_two_sub_one
end Parity
