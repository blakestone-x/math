import Mathlib.Data.Nat.Find
import Mathlib.Order.Monotone.Basic
import Mathlib.Tactic

namespace P4Profile

def lo (w s : ℕ) : ℕ := s-w
def hi (u s : ℕ) : ℕ := min u s
def admiss (u w s a : ℕ) : Prop := lo w s ≤ a ∧ a ≤ hi u s

def crosses (u w : ℕ) (f g : ℕ → ℕ) (s a : ℕ) : Prop :=
  lo w s ≤ a ∧ (hi u s < a ∨ g (s-a) ≤ f a)

theorem interval_nonempty {u w s : ℕ} (hs : s ≤ u+w) : lo w s ≤ hi u s := by
  unfold lo hi
  omega

theorem crossing_exists (u w : ℕ) (f g : ℕ → ℕ) (s : ℕ) :
    ∃ a, crosses u w f g s a := by
  refine ⟨max (lo w s) (hi u s+1), le_max_left .., Or.inl ?_⟩
  omega

noncomputable def pivot (u w : ℕ) (f g : ℕ → ℕ) (s : ℕ) : ℕ := by
  classical
  exact Nat.find (crossing_exists u w f g s)

theorem pivot_spec (u w : ℕ) (f g : ℕ → ℕ) (s : ℕ) :
    crosses u w f g s (pivot u w f g s) := by
  classical
  exact Nat.find_spec (crossing_exists u w f g s)

theorem pivot_min {u w : ℕ} {f g : ℕ → ℕ} {s a : ℕ}
    (ha : crosses u w f g s a) : pivot u w f g s ≤ a := by
  classical
  exact Nat.find_min' (crossing_exists u w f g s) ha

theorem pivot_bounds {u w : ℕ} {f g : ℕ → ℕ} {s : ℕ} (hs : s ≤ u+w) :
    lo w s ≤ pivot u w f g s ∧ pivot u w f g s ≤ hi u s+1 := by
  have hb := interval_nonempty hs
  exact ⟨(pivot_spec u w f g s).1, pivot_min ⟨by omega, Or.inl (by omega)⟩⟩

theorem left_of_pivot {u w : ℕ} {f g : ℕ → ℕ} {s a : ℕ}
    (ha : lo w s ≤ a) (hp : a < pivot u w f g s) : f a < g (s-a) := by
  by_contra! hn
  have := pivot_min (u:=u) (w:=w) (f:=f) (g:=g) (s:=s) ⟨ha, Or.inr hn⟩
  omega

theorem right_of_pivot {u w : ℕ} {f g : ℕ → ℕ} {s a : ℕ}
    (hf : Monotone f) (hg : Monotone g) (ha : a ≤ hi u s)
    (hp : pivot u w f g s ≤ a) : g (s-a) ≤ f a := by
  have h := (pivot_spec u w f g s).2
  rcases h with h|h
  · omega
  · exact (hg (by omega : s-a ≤ s-pivot u w f g s)).trans (h.trans (hf hp))

def deficit (f g : ℕ → ℕ) (s a : ℕ) := max (f a) (g (s-a))

theorem pivot_adjacent_optimum {u w : ℕ} {f g : ℕ → ℕ} {s a : ℕ}
    (hf : Monotone f) (hg : Monotone g) (ha : admiss u w s a) :
    ∃ b, admiss u w s b ∧
      (b = pivot u w f g s ∨ b+1 = pivot u w f g s) ∧
      deficit f g s b ≤ deficit f g s a := by
  have hs : s ≤ u+w := by
    have := ha.1
    have := ha.2
    unfold lo hi at *
    omega
  have hb := pivot_bounds (f:=f) (g:=g) hs
  by_cases h : a < pivot u w f g s
  · let b := pivot u w f g s-1
    have hb' : admiss u w s b := by
      have hla := ha.1
      have hhb := hb.2
      exact ⟨by omega, by omega⟩
    have hbl : b < pivot u w f g s := by omega
    have h1 := left_of_pivot (f:=f) (g:=g) hb'.1 hbl
    have h2 := hg (show s-b ≤ s-a by omega)
    refine ⟨b,hb',Or.inr (by omega),?_⟩
    exact max_le (h1.le.trans (h2.trans (le_max_right ..))) (h2.trans (le_max_right ..))
  · have hp : pivot u w f g s ≤ a := by omega
    have hb' : admiss u w s (pivot u w f g s) := ⟨hb.1,hp.trans ha.2⟩
    have h1 := right_of_pivot hf hg hb'.2 (le_refl _)
    have h2 := hf hp
    refine ⟨pivot u w f g s,hb',Or.inl rfl,?_⟩
    exact max_le (h2.trans (le_max_left ..)) (h1.trans (h2.trans (le_max_left ..)))

theorem pivot_mono {u w : ℕ} {f g : ℕ → ℕ} {s t : ℕ}
    (hg : Monotone g) (hst : s ≤ t) :
    pivot u w f g s ≤ pivot u w f g t := by
  have ht := pivot_spec u w f g t
  apply pivot_min
  refine ⟨?_,?_⟩
  · have htl := ht.1
    unfold lo at *
    omega
  · rcases ht.2 with h|h
    · left
      unfold hi at *
      omega
    · exact Or.inr ((hg (by omega : s-pivot u w f g t ≤ t-pivot u w f g t)).trans h)

end P4Profile

#print axioms P4Profile.interval_nonempty
#print axioms P4Profile.crossing_exists
#print axioms P4Profile.pivot_spec
#print axioms P4Profile.pivot_min
#print axioms P4Profile.pivot_bounds
#print axioms P4Profile.left_of_pivot
#print axioms P4Profile.right_of_pivot
#print axioms P4Profile.pivot_adjacent_optimum
#print axioms P4Profile.pivot_mono
