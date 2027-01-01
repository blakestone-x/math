import SimpleSection
import Example60
open CD
namespace Solvability
theorem below (G : Type) [Group G] [Finite G] (h : delta G < 57) : IsSolvable G := by
  by_contra ns
  exact (not_le.mpr h) (nonsolvable ns)

/-- The complete set of strict thresholds in Question 4. -/
theorem question_four (m : ℕ) :
    (∀ (G : Type) [Group G] [Finite G], delta G < m → IsSolvable G) ↔ m ≤ 57 :=
  ⟨Spectrum.Census.Example60.upper m,fun h G _ _ d => below G (d.trans_le h)⟩
end Solvability
