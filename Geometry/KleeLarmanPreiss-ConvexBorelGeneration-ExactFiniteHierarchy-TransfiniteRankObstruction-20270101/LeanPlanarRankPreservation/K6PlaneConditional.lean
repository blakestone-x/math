import K6PlaneLift
namespace K6Plane
open Set Classical
noncomputable section
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

def accum (D : ℕ→Set E) : ℕ→Set E
  | 0 => D 0
  | n+1 => accum D n ∩ D (n+1)

omit [NormedAddCommGroup E] [NormedSpace ℝ E] in
theorem accum_antitone (D : ℕ→Set E) : Antitone (accum D) :=
  antitone_nat_of_succ_le (fun _ => inter_subset_left)

omit [NormedAddCommGroup E] [NormedSpace ℝ E] in
theorem accum_all (D : ℕ→Set E) {x : E} {n : ℕ} (h : ∀ j,x∈D j) : x∈accum D n := by
  induction n with
  | zero => exact h 0
  | succ n ih => exact ⟨ih,h (n+1)⟩

omit [NormedAddCommGroup E] [NormedSpace ℝ E] in
theorem accum_subset (D : ℕ→Set E) (n : ℕ) : accum D n⊆D n := by
  cases n with
  | zero => exact subset_rfl
  | succ n => exact inter_subset_right

theorem rank_two_countInter {D : ℕ→Set E} (hD : ∀ j,K6.ConvRank 1 (D j)) :
    K6.ConvRank 2 (⋂ j,D j) := by
  have hA : ∀ j,K6.ConvRank 1 (accum D j) := by
    intro j
    induction j with
    | zero => exact hD 0
    | succ j ih => exact rank_inter_pair ih (hD (j+1))
  have he : (⋂ j,accum D j)=(⋂ j,D j) := by
    ext x
    simp only [mem_iInter]
    exact ⟨fun h j => accum_subset D j (h j),fun h j => accum_all D h⟩
  rw [← he]
  exact K6.ConvRank.inter (by decide) (accum_antitone D) hA

theorem planar_rank_from_faces [FiniteDimensional ℝ E] {n : ℕ} {C : Set E}
    (hOrd : OrdRank n C) (hC : Convex ℝ C) (hi : (interior C).Nonempty)
    {F : ℕ → Set E} (hF : ∀ j,IsClosed (F j) ∧ Convex ℝ (F j) ∧ IsExtreme ℝ (closure C) (F j) ∧
      ∃ f : ℝ→ᵃ[ℝ] E,F j⊆range f)
    (hcover : ∀ x∈closure C, x∉interior (closure C) → x∉(closure C).extremePoints ℝ → ∃ j,x∈F j) :
    K6.ConvRank n C := by
  cases n with
  | zero => exact K6.ConvRank.zero (ord_zero_closed hOrd) hC
  | succ n =>
    by_cases h0:n=0
    · subst n; exact ord_convex_rank_one hOrd hC
    have h2 : 2≤n+1 := by omega
    let K := closure C
    have hcK : IsClosed K := isClosed_closure
    have hK : Convex ℝ K := hC.closure
    have hcover' : ∀ x∈K,x∉C → x∉K.extremePoints ℝ → ∃ j,x∈F j := by
      intro x hx hxC hxN
      apply hcover x hx _ hxN
      intro h
      have : x∈interior C := by rwa [hC.interior_closure_eq_interior_of_nonempty_interior hi] at h
      exact hxC (interior_subset this)
    have hL : K6.ConvRank (n+1) (lift K C) := by
      simpa [Nat.max_eq_left (by omega : 1≤n+1)] using lift_rank hcK hK hOrd
    have hD : ∀ j,K6.ConvRank 1 (faceConstraint K C (F j)) := by
      intro j
      obtain ⟨hcF,hvF,heF,f,hline⟩ := hF j
      exact faceConstraint_rank hcK hK hC subset_closure hcF hvF heF hline
    rw [lift_face_identity subset_closure hcover']
    exact rank_inter_pair hL (K6.rank_mono h2 (rank_two_countInter hD))
end
end K6Plane

#print axioms K6Plane.accum
#print axioms K6Plane.accum_antitone
#print axioms K6Plane.accum_all
#print axioms K6Plane.accum_subset
#print axioms K6Plane.rank_two_countInter
#print axioms K6Plane.planar_rank_from_faces
