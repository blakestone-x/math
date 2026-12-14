import Lean

/-!
A kernel-checked counting interface for the original 22-point palette guard.
Each entry of `nonDiameterCounts` counts one realized non-diameter distance.
The caller identifies the actual original pair classes and provides their
disjoint total bound; no geometry or downstream case split is asserted here.
-/

set_option maxRecDepth 10000

namespace Erdos132.Counting

def classMass : List Nat → Nat
  | [] => 0
  | x :: xs => x + classMass xs

theorem mul_length_le_classMass (q : Nat) (counts : List Nat)
    (hRich : ∀ c ∈ counts, q ≤ c) :
    q * counts.length ≤ classMass counts := by
  induction counts with
  | nil => exact Nat.le_refl 0
  | cons c cs ih =>
      have hc : q ≤ c := hRich c (.head _)
      have hcs : ∀ k ∈ cs, q ≤ k := by
        intro k hk
        exact hRich k (.tail _ hk)
      change q * (cs.length + 1) ≤ c + classMass cs
      rw [Nat.mul_succ]
      rw [Nat.add_comm (q * cs.length) q]
      exact Nat.add_le_add hc (ih hcs)

/-- If at least two original pairs are diametral and all other realized
    distance classes contain at least 23 original pairs, then the diameter
    plus the other labels number at most ten. -/
theorem palette_le_ten_at_22 (diameterPairs : Nat)
    (nonDiameterCounts : List Nat)
    (hDiameter : 2 ≤ diameterPairs)
    (hRich : ∀ c ∈ nonDiameterCounts, 23 ≤ c)
    (hOriginalPairs :
      diameterPairs + classMass nonDiameterCounts ≤ 22 * 21 / 2) :
    nonDiameterCounts.length + 1 ≤ 10 := by
  by_cases hTen : 10 ≤ nonDiameterCounts.length
  · have h230 : 230 ≤ classMass nonDiameterCounts :=
      Nat.le_trans (Nat.mul_le_mul_left 23 hTen)
        (mul_length_le_classMass 23 nonDiameterCounts hRich)
    have h232 : 232 ≤ diameterPairs + classMass nonDiameterCounts :=
      Nat.add_le_add hDiameter h230
    have hBudget : 22 * 21 / 2 = 231 := by decide
    rw [hBudget] at hOriginalPairs
    have hFalse : 232 ≤ 231 := Nat.le_trans h232 hOriginalPairs
    exact False.elim ((Nat.not_succ_le_self 231) hFalse)
  · exact Nat.lt_of_not_ge hTen

#print axioms mul_length_le_classMass
#print axioms palette_le_ten_at_22

end Erdos132.Counting
