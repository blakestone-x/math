import K6Graph
import Mathlib.Analysis.Convex.Caratheodory
import Mathlib.Analysis.Convex.Extreme
import Mathlib.LinearAlgebra.AffineSpace.FiniteDimensional
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Tactic.FunProp
import Mathlib.Analysis.LocallyConvex.Separation
namespace K6Plane
open Set Metric Classical
open scoped BigOperators
noncomputable section
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

def hullPiece (S : Set E) (k : ℕ) : Set E :=
  (fun p : (Fin k→ℝ) × (Fin k→E) => ∑ i,p.1 i • p.2 i) ''
    (stdSimplex ℝ (Fin k) ×ˢ {z : Fin k→E | ∀ i,z i∈S})

theorem compact_hullPiece {S : Set E} (hS : IsCompact S) (k : ℕ) : IsCompact (hullPiece S k) := by
  apply IsCompact.image
  · exact (isCompact_stdSimplex ℝ (Fin k)).prod (isCompact_pi_infinite (s:=fun _ : Fin k => S) (fun _ => hS))
  · fun_prop

theorem hullPiece_subset (S : Set E) (k : ℕ) : hullPiece S k ⊆ convexHull ℝ S := by
  rintro x ⟨⟨w,z⟩,⟨hw,hz⟩,rfl⟩
  exact mem_convexHull_of_exists_fintype w z hw.1 hw.2 (fun i => hz i) rfl

theorem compact_convexHull [FiniteDimensional ℝ E] {S : Set E} (hS : IsCompact S) : IsCompact (convexHull ℝ S) := by
  let N := Module.finrank ℝ E+1
  have he : convexHull ℝ S = ⋃ k∈Iic N,hullPiece S k := by
    apply Subset.antisymm
    · intro x hx
      obtain ⟨ι,hι,z,w,hz,hind,hw,hsum,hx⟩ := eq_pos_convex_span_of_mem_convexHull hx
      letI := hι
      let k := Fintype.card ι
      have hk : k≤N := hind.card_le_finrank_succ.trans (Nat.add_le_add_right (Submodule.finrank_le _) 1)
      let e : Fin k ≃ ι := (Fintype.equivFin ι).symm
      apply mem_iUnion.mpr
      refine ⟨k,mem_iUnion.mpr ⟨hk,?_⟩⟩
      refine ⟨(w∘e,z∘e),⟨?_,?_⟩,?_⟩
      · exact ⟨fun i => (hw (e i)).le,by simpa [Function.comp_def,Equiv.sum_comp] using hsum⟩
      · exact fun i => hz ⟨e i,rfl⟩
      · change (∑ i,w (e i) • z (e i))=x
        rw [Equiv.sum_comp e (fun j => w j • z j),hx]
    · exact iUnion₂_subset (fun k _ => hullPiece_subset S k)
  rw [he]
  exact (finite_le_nat N).isCompact_biUnion (fun k _ => compact_hullPiece hS k)

def FSigma (S : Set E) : Prop := ∃ A : ℕ → Set E, (∀ j,IsClosed (A j)) ∧ S=⋃ j,A j

omit [NormedSpace ℝ E] in
theorem fsigma_union {S : ℕ → Set E} (h : ∀ j,FSigma (S j)) : FSigma (⋃ j,S j) := by
  choose A hA hEq using h
  obtain ⟨e,he⟩ := exists_surjective_nat (ℕ×ℕ)
  refine ⟨fun j => A (e j).1 (e j).2,fun j => hA _ _,?_⟩
  ext x
  simp only [hEq,mem_iUnion]
  constructor
  · rintro ⟨i,j,hij⟩
    obtain ⟨k,hk⟩ := he (i,j)
    exact ⟨k,by simpa [hk] using hij⟩
  · rintro ⟨k,hk⟩
    exact ⟨(e k).1,(e k).2,hk⟩

omit [NormedSpace ℝ E] in
theorem fsigma_closed {S : Set E} (h : IsClosed S) : FSigma S :=
  ⟨fun _ => S,fun _ => h,(iUnion_const S).symm⟩

omit [NormedSpace ℝ E] in
theorem fsigma_pair_union {S T : Set E} (hs : FSigma S) (ht : FSigma T) : FSigma (S∪T) := by
  obtain ⟨A,hA,hS⟩ := hs
  obtain ⟨B,hB,hT⟩ := ht
  refine ⟨fun j => A j∪B j,fun j => (hA j).union (hB j),?_⟩
  rw [hS,hT]
  ext x
  simp only [mem_union,mem_iUnion]
  exact ⟨fun h => h.elim (fun ⟨i,hi⟩ => ⟨i,Or.inl hi⟩) (fun ⟨i,hi⟩ => ⟨i,Or.inr hi⟩),fun ⟨i,h⟩ => h.elim (fun hi => Or.inl ⟨i,hi⟩) (fun hi => Or.inr ⟨i,hi⟩)⟩

omit [NormedSpace ℝ E] in
theorem fsigma_inter_closed {S T : Set E} (hs : FSigma S) (ht : IsClosed T) : FSigma (S∩T) := by
  obtain ⟨A,hA,hS⟩ := hs
  refine ⟨fun j => A j∩T,fun j => (hA j).inter ht,?_⟩
  rw [hS,iUnion_inter]

omit [NormedSpace ℝ E] in
theorem fsigma_open {S : Set E} (h : IsOpen S) : FSigma S := by
  obtain ⟨A,hA,hS⟩ := h.isClosed_compl.isGδ.eq_iInter_nat
  refine ⟨fun j => (A j)ᶜ,fun j => (hA j).isClosed_compl,?_⟩
  rw [← compl_iInter,← hS,compl_compl]

theorem fsigma_convex_rank_one [FiniteDimensional ℝ E] {S : Set E} (hσ : FSigma S) (hC : Convex ℝ S) :
    K6.ConvRank 1 S := by
  obtain ⟨A,hA,hEq⟩ := hσ
  let D : ℕ → Set E := fun j => ⋃ k∈Iic j,A k∩closedBall 0 (j:ℝ)
  have hK : ∀ j,IsCompact (D j) := fun j => (finite_le_nat j).isCompact_biUnion
    (fun k _ => (isCompact_closedBall 0 _).inter_left (hA k))
  have hDS : ∀ j,D j⊆S := by
    intro j x hx
    simp only [D,mem_iUnion,mem_Iic,mem_inter_iff] at hx
    obtain ⟨k,_,hk,_⟩ := hx
    rw [hEq]
    exact mem_iUnion.mpr ⟨k,hk⟩
  have hmon : Monotone D := by
    intro i j hij x hx
    simp only [D,mem_iUnion,mem_Iic,mem_inter_iff] at hx ⊢
    obtain ⟨k,hki,hxk,hxd⟩ := hx
    exact ⟨k,hki.trans hij,hxk,closedBall_subset_closedBall (by exact_mod_cast hij) hxd⟩
  have hcover : S=⋃ j,convexHull ℝ (D j) := by
    apply Subset.antisymm
    · intro x hx
      rw [hEq] at hx
      obtain ⟨k,hk⟩ := mem_iUnion.mp hx
      obtain ⟨j,hj⟩ := exists_nat_gt (dist x 0)
      refine mem_iUnion.mpr ⟨max j k,subset_convexHull ℝ _ ?_⟩
      simp only [D,mem_iUnion,mem_Iic,mem_inter_iff,mem_closedBall]
      exact ⟨k,le_max_right _ _,hk,hj.le.trans (by exact_mod_cast le_max_left j k)⟩
    · exact iUnion_subset (fun j => convexHull_min (hDS j) hC)
  rw [hcover]
  exact K6.ConvRank.union (by decide) (fun i j hij => convexHull_mono (hmon hij))
    (fun j => K6.ConvRank.zero (compact_convexHull (hK j)).isClosed (convex_convexHull ℝ _))
end
end K6Plane

#print axioms K6Plane.hullPiece
#print axioms K6Plane.compact_hullPiece
#print axioms K6Plane.hullPiece_subset
#print axioms K6Plane.compact_convexHull
#print axioms K6Plane.FSigma
#print axioms K6Plane.fsigma_union
#print axioms K6Plane.fsigma_closed
#print axioms K6Plane.fsigma_pair_union
#print axioms K6Plane.fsigma_inter_closed
#print axioms K6Plane.fsigma_open
#print axioms K6Plane.fsigma_convex_rank_one
