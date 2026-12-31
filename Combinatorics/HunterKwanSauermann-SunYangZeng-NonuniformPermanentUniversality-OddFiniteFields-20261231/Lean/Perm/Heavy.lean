import Perm.Final
namespace Perm
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {J : Type*} [Fintype J] [DecidableEq J]

def collisionMass (w : J → ℝ) : ℝ := ∑ j, (w j)^2

def heavyMass (H : Finset J) (w : J → ℝ) : ℝ := ∑ j ∈ H, w j

theorem heavy_cauchy (H : Finset J) (w : J → ℝ) : heavyMass H w ^ 2 ≤ (H.card : ℝ) * collisionMass w := by
  have h := Finset.sum_mul_sq_le_sq_mul_sq (R:=ℝ) H (fun _ => 1) w
  have hh : ∑ j ∈ H, w j ^ 2 ≤ collisionMass w := by
    apply Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) 
    intro i _ _; positivity
  simp only [one_mul,one_pow,Finset.sum_const,nsmul_eq_mul,mul_one] at h
  exact le_trans h (mul_le_mul_of_nonneg_left hh (by positivity))

-- The strict contraction coefficient in the two heavy-span cases of §4.
theorem heavy_coefficient (q α D m h : ℝ) (r s : ℕ)
    (hq : 2 < q) (hα : 0 ≤ α) (hα1 : α < 1) (hD : 0 ≤ D) (hm : 0 < m)
    (hrs : r ≤ s) (hc : m^2 ≤ h*D)
    (hfull : r = s → h ≤ (2/q)*q^r) (hproper : r < s → h ≤ q^r) :
    (1/q^r)*α^(s-r) ≤ max α (2/q) * D / m^2 := by
  have hq0 : 0 < q := by linarith
  have hqr : 0 < q^r := by positivity
  apply (le_div_iff₀ (sq_pos_of_pos hm)).mpr
  by_cases he : r = s
  · subst s
    simp only [Nat.sub_self,pow_zero,mul_one]
    rw [show 1 / q^r * m^2 = m^2 / q^r by ring]
    apply (div_le_iff₀ hqr).mpr
    -- Move m² across the denominator, then use the quadratic class count.
    have hu : m^2 ≤ ((2/q)*q^r)*D := le_trans hc (mul_le_mul_of_nonneg_right (hfull rfl) hD)
    have hv : (2/q)*D ≤ max α (2/q)*D := mul_le_mul_of_nonneg_right (le_max_right _ _) hD
    calc
      _ ≤ ((2/q)*q^r)*D := hu
      _ = ((2/q)*D)*q^r := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right hv hqr.le
  · have hrlt : r < s := lt_of_le_of_ne hrs he
    have hpa : α^(s-r) ≤ α := by simpa using pow_le_pow_of_le_one hα hα1.le (show 1 ≤ s-r by omega)
    have hu : m^2 ≤ q^r*D := le_trans hc (mul_le_mul_of_nonneg_right (hproper hrlt) hD)
    calc
      _ = α^(s-r) * (m^2 / q^r) := by ring
      _ ≤ α * (m^2 / q^r) := mul_le_mul_of_nonneg_right hpa (by positivity)
      _ ≤ α * D := mul_le_mul_of_nonneg_left ((div_le_iff₀ hqr).mpr (by simpa [mul_comm] using hu)) hα
      _ ≤ _ := mul_le_mul_of_nonneg_right (le_max_left _ _) hD

theorem heavy_coefficient_strict (q α : ℝ) (hq : 2 < q) (hα : α < 1) : max α (2/q) < 1 := by
  rw [max_lt_iff]
  refine ⟨hα, (div_lt_iff₀ (by linarith : 0<q)).mpr ?_⟩
  linarith

end Perm

#print axioms Perm.collisionMass
#print axioms Perm.heavyMass
#print axioms Perm.heavy_cauchy
#print axioms Perm.heavy_coefficient
#print axioms Perm.heavy_coefficient_strict
