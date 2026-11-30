import Affine16Core
import Mathlib.Data.Fintype.Card

/-! For finite square matrices, one verified inverse product is sufficient. -/

namespace Affine16

theorem inverse_reverse (b q : Mat) (hbq : comp b q = identity) :
    comp q b = identity := by
  have hs : Function.Surjective (act b) := by
    intro x
    refine ⟨act q x, ?_⟩
    rw [← act_comp, hbq, act_identity]
  have hi : Function.Injective (act b) := Finite.injective_iff_surjective.mpr hs
  have hqb (x : V) : act (comp q b) x = x := by
    apply hi
    simp only [act_comp]
    rw [← act_comp b q, hbq, act_identity]
  cases hm : comp q b with
  | mk c0 c1 c2 c3 =>
      have h0 := hqb 1#4
      have h1 := hqb 2#4
      have h2 := hqb 4#4
      have h3 := hqb 8#4
      simp [hm, act, select] at h0 h1 h2 h3
      simp [identity, h0, h1, h2, h3]

end Affine16

#print axioms Affine16.inverse_reverse
