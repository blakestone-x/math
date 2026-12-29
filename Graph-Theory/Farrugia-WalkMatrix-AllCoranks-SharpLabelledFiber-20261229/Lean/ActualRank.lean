import ActualFamily
namespace WalkFiber
open Finset
open scoped BigOperators

noncomputable def liftLin (k:ℕ):(Cell k→ℝ)→ₗ[ℝ](Vertex k→ℝ) where
  toFun:=lift k
  map_add' x y:=by funext v; rfl
  map_smul' a x:=by funext v; rfl

theorem liftLin_injective (k:ℕ):Function.Injective (liftLin k):=by
  intro x y he
  funext i
  cases i with
  | inl i=>exact congrFun he (.inl (i,false))
  | inr i=>exact congrFun he (.inr i)

noncomputable def walkColumnSpan (k:ℕ) (b:Fin k→Fin k→Bool):Submodule ℝ (Vertex k→ℝ):=
  Submodule.span ℝ (Set.range (fun j:Fin (3*k)=>walk (familyAdj k b) (fun _=>1) j.val))

theorem family_column_space (k:ℕ) (hk:0<k) (b:Fin k→Fin k→Bool):
    walkColumnSpan k b=(liftLin k).range:=by
  apply le_antisymm
  · apply Submodule.span_le.mpr
    rintro _ ⟨j,rfl⟩
    exact ⟨walk (quotient k (chosenFlag k-1)) (fun _=>1) j.val,(common_walk k b j.val).symm⟩
  · rintro _ ⟨z,rfl⟩
    obtain ⟨c,hc⟩:=actual_quotient_span k hk z
    have he:liftLin k z=∑ j:Fin (2*k),c j • walk (familyAdj k b) (fun _=>1) j.val:=by
      funext v
      simp only [Finset.sum_apply,Pi.smul_apply,smul_eq_mul,common_walk]
      exact hc (cell k v)
    rw [he]
    apply Submodule.sum_mem
    intro j hj
    apply Submodule.smul_mem
    apply Submodule.subset_span
    exact ⟨⟨j.val,by have hj:=j.isLt; omega⟩,rfl⟩

theorem family_walk_rank (k:ℕ) (hk:0<k) (b:Fin k→Fin k→Bool):
    Module.finrank ℝ (walkColumnSpan k b)=2*k:=by
  rw [family_column_space k hk b,LinearMap.finrank_range_of_inj (liftLin_injective k)]
  simp [Cell]
  omega

theorem family_corank (k:ℕ) (hk:0<k) (b:Fin k→Fin k→Bool):
    Fintype.card (Vertex k)-Module.finrank ℝ (walkColumnSpan k b)=k:=by
  rw [family_walk_rank k hk b]
  simp [Vertex]
  omega

theorem sharp_all_coranks (k:ℕ) (hk:0<k):
    ∃ A:Mat (Vertex k),Simple A ∧
      Fintype.card (Vertex k)-Module.finrank ℝ (walkColumnSpan k (fun _ _=>false))=k ∧
      (∀ v:Vertex k,v=center k hk ∨ A v (center k hk)=1 ∨
        ∃ w:Vertex k,A v w=1∧A w (center k hk)=1) ∧
      ∃ F:Finset (Mat (Vertex k)),(∀ A',A'∈F↔Simple A'∧SameWalk A A' (fun _=>1) (3*k)) ∧
      F.card=2^k.choose 2:=by
  refine ⟨familyAdj k (fun _ _=>false),family_simple k _ (fun _ _=>rfl),family_corank k hk _,?_,?_⟩
  · exact all_vertices_close_to_center k hk _
  · exact actual_family_fiber k hk _ (fun _ _=>rfl)

end WalkFiber

#print axioms WalkFiber.liftLin_injective
#print axioms WalkFiber.family_column_space
#print axioms WalkFiber.family_walk_rank
#print axioms WalkFiber.family_corank
#print axioms WalkFiber.sharp_all_coranks
