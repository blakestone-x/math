import K6PlaneNonextreme
namespace K6Plane
open Set Metric Classical
noncomputable section

theorem convex_real_fsigma {C : Set ℝ} (hC : Convex ℝ C) : FSigma C := by
  let L : Set ℝ := {x∈C | ∀ y∈C,x≤y}
  let R : Set ℝ := {x∈C | ∀ y∈C,y≤x}
  have hl : L.Subsingleton := fun x hx y hy => le_antisymm (hx.2 y hy.1) (hy.2 x hx.1)
  have hr : R.Subsingleton := fun x hx y hy => le_antisymm (hy.2 x hx.1) (hx.2 y hy.1)
  have he : C=interior C∪L∪R := by
    apply Subset.antisymm
    · intro x hx
      by_cases hL:x∈L
      · exact Or.inl (Or.inr hL)
      by_cases hR:x∈R
      · exact Or.inr hR
      have h1 : ¬∀ y∈C,x≤y := fun h => hL ⟨hx,h⟩
      have h2 : ¬∀ y∈C,y≤x := fun h => hR ⟨hx,h⟩
      push Not at h1 h2
      obtain ⟨a,ha,hax⟩ := h1
      obtain ⟨b,hb,hxb⟩ := h2
      exact Or.inl (Or.inl (mem_interior_iff_mem_nhds.mpr (Filter.mem_of_superset (Ioo_mem_nhds hax hxb)
        (Ioo_subset_Icc_self.trans (hC.ordConnected.out ha hb)))))
    · exact union_subset (union_subset interior_subset (fun _ h => h.1)) (fun _ h => h.1)
  rw [he]
  exact fsigma_pair_union (fsigma_pair_union (fsigma_open isOpen_interior) (fsigma_closed hl.isClosed)) (fsigma_closed hr.isClosed)

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

omit [NormedSpace ℝ E] in
theorem real_image_fsigma {S : Set ℝ} (hS : FSigma S) {f : ℝ→E} (hf : Continuous f) : FSigma (f '' S) := by
  obtain ⟨A,hA,hEq⟩ := hS
  obtain ⟨e,he⟩ := exists_surjective_nat (ℕ×ℕ)
  let B : ℕ→Set E := fun k => f '' (A (e k).1∩closedBall 0 ((e k).2:ℝ))
  refine ⟨B,fun k => (((isCompact_closedBall 0 _).inter_left (hA _)).image hf).isClosed,?_⟩
  rw [hEq]
  ext x
  constructor
  · rintro ⟨y,hy,rfl⟩
    obtain ⟨i,hi⟩ := mem_iUnion.mp hy
    obtain ⟨j,hj⟩ := exists_nat_gt (dist y 0)
    obtain ⟨k,hk⟩ := he (i,j)
    exact mem_iUnion.mpr ⟨k,y,by rw [hk]; exact ⟨hi,hj.le⟩,rfl⟩
  · intro hx
    obtain ⟨k,y,hy,rfl⟩ := mem_iUnion.mp hx
    exact ⟨y,mem_iUnion.mpr ⟨_,hy.1⟩,rfl⟩

theorem line_subset_fsigma {C : Set E} (hC : Convex ℝ C) {f : ℝ→ᵃ[ℝ] E} (hsub : C⊆range f) :
    FSigma C := by
  have h : FSigma (f '' (f ⁻¹' C)) := real_image_fsigma (convex_real_fsigma (hC.affine_preimage f))
    f.continuous_of_finiteDimensional
  rwa [image_preimage_eq_of_subset hsub] at h

end
end K6Plane

#print axioms K6Plane.convex_real_fsigma
#print axioms K6Plane.real_image_fsigma
#print axioms K6Plane.line_subset_fsigma
