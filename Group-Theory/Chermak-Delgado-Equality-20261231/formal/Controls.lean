import Example60
import Example10
import Exclusions
open CD Spectrum Spectrum.Census

namespace Controls
attribute [local instance] Example60.structureTable Example10.structureTable
/- Each control is a proved negation of an erroneous strengthening. -/
theorem strict_endpoint : ¬ (∀ (G : Type) [Group G] [Finite G], delta G ≤ 57 → IsSolvable G) :=
  fun h => Example60.nonsolvable (h _ Example60.deficit.le)

theorem three_missing : ¬ (∃ (G : Type) (_ : Group G) (_ : Finite G),
    ¬IsMulCommutative G ∧ delta G = 3) := by
  rintro ⟨G,g,f,n,d⟩
  have := allowed n
  omega

theorem two_alone : ¬ Occurs 4 (fun p => p = 2) := by
  rintro ⟨G,g,f,n,d,s⟩
  have e : Nat.card G = 27 := by
    rcases low_cases n d.le with h|h
    · omega
    exact h.2
  have r : 3 = 2 := s 3 (by decide) (by rw [e]; decide)
  contradiction

theorem three_alone : ¬ Occurs 1 (fun p => p = 3) := by
  rintro ⟨G,g,f,n,d,s⟩
  have e : Nat.card G = 8 := by
    rcases low_cases n (by omega) with h|h
    · exact h.2.2
    omega
  have r : 2 = 3 := s 2 Nat.prime_two (by rw [e]; decide)
  contradiction

/-- Even supplying a plausible shorter list cannot lower the certified count. -/
theorem truncated {c : Example10.T → ℕ} {l : List Example10.T}
    {r : Fin 14 → ℕ} {k : ℕ} : ¬ Cert c l r k := by
  intro h
  have ne := h.count.symm.trans Example10.counted
  contradiction
end Controls
