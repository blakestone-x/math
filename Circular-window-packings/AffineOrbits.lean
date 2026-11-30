import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-! Classification of affine orbits of ordered triples by the ratio (z-y)/(x-y).
The third entry may even coincide with one of the first two. -/
namespace AffineSequencing

variable {K : Type*} [Field K]

/-- Two values determine an affine map on a field uniquely. -/
theorem affine_unique {m b n c x y : K} (hxy : x ≠ y)
    (hx : m*x+b = n*x+c) (hy : m*y+b = n*y+c) : m = n ∧ b = c := by
  have slope : m * (x-y) = n * (x-y) := calc
    m*(x-y) = (m*x+b) - (m*y+b) := by ring
    _ = (n*x+c) - (n*y+c) := by rw [hx, hy]
    _ = n*(x-y) := by ring
  have hm : m = n := mul_right_cancel₀ (sub_ne_zero.mpr hxy) slope
  subst n
  exact ⟨rfl, add_left_cancel hx⟩

/-- Ratios classify triples up to invertible affine change of coordinates. -/
theorem same_orbit_iff_ratio {x y z u v w : K} (hxy : x ≠ y) (huv : u ≠ v) :
    (∃ m b : K, m ≠ 0 ∧ m*x+b=u ∧ m*y+b=v ∧ m*z+b=w) ↔
    (z-y)/(x-y) = (w-v)/(u-v) := by
  have hx := sub_ne_zero.mpr hxy
  have hu := sub_ne_zero.mpr huv
  constructor
  · rintro ⟨m,b,_,rfl,rfl,rfl⟩
    apply (div_eq_div_iff hx hu).mpr
    ring
  · intro h
    let m := (u-v)/(x-y)
    have hfirst : m*(x-y) = u-v := div_mul_cancel₀ _ hx
    have hlast : m*(z-y) = w-v := by
      calc
        m*(z-y) = ((z-y)*(u-v))/(x-y) := by dsimp [m]; ring
        _ = ((w-v)*(x-y))/(x-y) := by rw [(div_eq_div_iff hx hu).mp h]
        _ = w-v := mul_div_cancel_right₀ _ hx
    refine ⟨m,v-m*y,div_ne_zero hu hx,?_,?_,?_⟩
    · calc
        m*x+(v-m*y) = m*(x-y)+v := by ring
        _ = u := by rw [hfirst]; ring
    · ring
    · calc
        m*z+(v-m*y) = m*(z-y)+v := by ring
        _ = w := by rw [hlast]; ring

#print axioms affine_unique
#print axioms same_orbit_iff_ratio
end AffineSequencing
