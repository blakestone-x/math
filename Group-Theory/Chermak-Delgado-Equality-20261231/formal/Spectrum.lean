import Exclusions
import Realize
open CD
namespace Spectrum

/-- The range when the allowed prime set is unrestricted. -/
theorem spectrum (k : ℕ) :
    (∃ (G : Type) (_ : Group G) (_ : Finite G), ¬IsMulCommutative G ∧ delta G = k)
    ↔ k = 1 ∨ 4 ≤ k := by
  constructor
  · rintro ⟨G,g,f,n,rfl⟩
    exact allowed n
  intro h
  obtain ⟨G,g,f,n,d,_⟩ := realize _ h
  exact ⟨G,g,f,n,d⟩

/-- Question 5, with the variable target k. -/
theorem threshold (m : ℕ) :
    (∀ k : ℕ, m ≤ k → ∃ (G : Type) (_ : Group G) (_ : Finite G),
      ¬IsMulCommutative G ∧ delta G = k) ↔ 4 ≤ m := by
  simp only [spectrum]
  constructor
  · intro h
    by_contra! low
    have := h 3 (by omega)
    omega
  exact fun h _ a => .inr (h.trans a)

/-- Precisely the prime sets that realize the entire nonabelian spectrum. -/
theorem fixed_prime (π : ℕ → Prop) :
    (∀ k : ℕ, Occurs k π ↔ k = 1 ∨ 4 ≤ k) ↔ π 2 ∧ π 3 := by
  refine ⟨fun h => needs π ((h 1).mpr (.inl rfl)) ((h 4).mpr (.inr le_rfl)),?_⟩
  rintro ⟨h2,h3⟩ k
  refine ⟨?_,fixed_suffices π h2 h3 k⟩
  rintro ⟨G,g,f,n,rfl,_⟩
  exact allowed n
end Spectrum
