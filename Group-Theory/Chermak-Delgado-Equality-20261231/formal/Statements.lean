import Spectrum
import SolvabilityAudit
open CD Subgroup
namespace CheckedAnswers
universe u

theorem exclusions (G : Type u) [Group G] [Finite G] (na : ¬IsMulCommutative G) :
    omitted G = 1 ∨ 4 ≤ omitted G := by
  suffices resize : ∀ (Y : Type) [Finite Y], (Y ≃ G) → omitted G = 1 ∨ 4 ≤ omitted G from
    resize (Fin (Nat.card G)) (Finite.equivFin G).symm
  intro Y _ e
  letI := e.group
  let f : Y ≃* G := e.mulEquiv
  have n : ¬IsMulCommutative Y := by
    intro _
    apply na
    refine ⟨⟨fun x y => ?_⟩⟩
    obtain ⟨x,rfl⟩ := f.surjective x
    obtain ⟨y,rfl⟩ := f.surjective y
    rw [← map_mul,← map_mul,mul_comm]
  rw [eq_delta,← delta_iso f]
  exact Spectrum.allowed n

theorem question_five_printed : ∃ m : ℕ, 0 < m ∧ ∀ k : ℕ, m ≤ k →
    ∃ (G : Type) (_ : Group G) (_ : Finite G), ¬IsMulCommutative G ∧ omitted G = m := by
  simp only [eq_delta]
  exact Spectrum.printed_question_five

theorem question_five (m : ℕ) :
    (∀ k : ℕ, m ≤ k → ∃ (G : Type) (_ : Group G) (_ : Finite G),
        ¬IsMulCommutative G ∧ omitted G = k) ↔ 4 ≤ m := by
  simp only [eq_delta]
  exact Spectrum.threshold m

theorem spectrum (k : ℕ) :
    (∃ (G : Type) (_ : Group G) (_ : Finite G), ¬IsMulCommutative G ∧ omitted G = k) ↔
      k = 1 ∨ 4 ≤ k := by
  simp only [eq_delta]
  exact Spectrum.spectrum k

theorem fixed_prime (π : ℕ → Prop) :
    (∀ k : ℕ, (∃ (G : Type) (_ : Group G) (_ : Finite G),
      ¬IsMulCommutative G ∧ omitted G = k ∧ (∀ p : ℕ, p.Prime → p ∣ Nat.card G → π p))
      ↔ k = 1 ∨ 4 ≤ k) ↔ π 2 ∧ π 3 := by
  simp only [eq_delta]
  exact Spectrum.fixed_prime π

theorem even_nilpotent (k : ℕ) (lo : 4 ≤ k) (ev : k % 2 = 0) :
    ∃ (G : Type) (_ : Group G) (_ : Finite G), Group.IsNilpotent G ∧
      ¬IsMulCommutative G ∧ omitted G = k ∧
      (∀ p : ℕ, p.Prime → p ∣ Nat.card G → p = 2 ∨ p = 3) := by
  simp only [eq_delta]
  exact Spectrum.even_nilpotent k lo ev
end CheckedAnswers

#print axioms Spectrum.odd_family
#print axioms Spectrum.low_cases
#print axioms Spectrum.needs
#print axioms Spectrum.Census.Residue26.deficit
#print axioms CheckedAnswers.exclusions
#print axioms CheckedAnswers.question_five_printed
#print axioms CheckedAnswers.question_five
#print axioms CheckedAnswers.spectrum
#print axioms CheckedAnswers.fixed_prime
#print axioms CheckedAnswers.even_nilpotent
