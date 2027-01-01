import QuestionFour
open CD Subgroup
namespace CheckedAnswers
universe u

/-- A literal count of individual subgroups beaten by another subgroup. -/
noncomputable def omitted (G : Type u) [Group G] :=
  Nat.card {H : Subgroup G // ∃ K : Subgroup G,
    Nat.card H * Nat.card (centralizer (H : Set G)) <
    Nat.card K * Nat.card (centralizer (K : Set G))}

theorem eq_delta (G : Type u) [Group G] : omitted G = delta G := by
  unfold omitted delta
  simp only [CD.Maximal, CD.m, not_forall, not_le]

theorem solvable (G : Type u) [Group G] [Finite G] (h : omitted G < 57) : IsSolvable G := by
  suffices resize : ∀ (Y : Type) [Finite Y], (Y ≃ G) → IsSolvable G from
    resize (Fin (Nat.card G)) (Finite.equivFin G).symm
  intro Y _ e
  letI := e.group
  let f : Y ≃* G := e.mulEquiv
  haveI : IsSolvable Y := Solvability.below Y (by rw [delta_iso f,← eq_delta]; exact h)
  exact solvable_of_surjective (f := f.toMonoidHom) f.surjective

theorem question_four (m : ℕ) :
    (∀ (G : Type) [Group G] [Finite G], omitted G < m → IsSolvable G) ↔ m ≤ 57 := by
  simp only [eq_delta]
  exact Solvability.question_four m
end CheckedAnswers
#print axioms Solvability.nonabelian_simple
#print axioms Solvability.section_count
#print axioms Solvability.nonsolvable
#print axioms Spectrum.Census.Example60.sharpness
#print axioms CheckedAnswers.solvable
#print axioms CheckedAnswers.question_four
