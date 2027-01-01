import Walsh.Support
open scoped BigOperators
namespace Walsh
noncomputable section
open Classical
variable {I : Type*} [Fintype I]
theorem primitive_card_bound {p : I → ℕ} (hp : ∀ i,(p i).Prime)
    (hinj : Function.Injective p) (T : (I→Fin 4) → Finset (ℚ×ℚ)) (C : ℕ)
    (hT : ∀ r q, SIntegralModel p r q → q∈T r) (hC : ∀ r,(T r).card≤C)
    (U : Finset (Tuple I)) (hU : ∀ u∈U, PrimitiveTuple p u) :
    U.card ≤ 4^Fintype.card I*C := by
  classical
  let W := (Finset.univ : Finset (I→Fin 4)).biUnion (fun r => (T r).image (Prod.mk r))
  have himage : U.image (normalize p) ⊆ W := by
    intro q hq
    obtain ⟨u,hu,rfl⟩ := Finset.mem_image.mp hq
    refine Finset.mem_biUnion.mpr ⟨u.r,Finset.mem_univ _,?_⟩
    exact Finset.mem_image.mpr ⟨(normalize p u).2,hT _ _ (normalized_SIntegral hp u (hU u hu).1),rfl⟩
  have hin : Set.InjOn (normalize p) (U:Set (Tuple I)) := fun u hu v hv heq =>
    normalize_injective hp hinj (hU u hu) (hU v hv) heq
  have hc : W.card ≤ (Fintype.card (I→Fin 4))*C := by
    unfold W
    refine Finset.card_biUnion_le.trans ?_
    calc
      _ ≤ ∑ r : I→Fin 4,C := Finset.sum_le_sum fun r _ =>
        (Finset.card_image_le).trans (hC r)
      _ = _ := by simp
  rw [Fintype.card_fun,Fintype.card_fin] at hc
  rw [← Finset.card_image_of_injOn hin]
  exact (Finset.card_le_card himage).trans hc
theorem primitive_family_finite {p : I → ℕ} (hp : ∀ i,(p i).Prime)
    (hinj : Function.Injective p) (T : (I→Fin 4) → Finset (ℚ×ℚ))
    (hT : ∀ r q,SIntegralModel p r q → q∈T r) : {u | PrimitiveTuple p u}.Finite := by
  let W := (Finset.univ : Finset (I→Fin 4)).biUnion (fun r => (T r).image (Prod.mk r))
  apply Set.Finite.of_injOn (f:=normalize p) ?_ (normalize_injective hp hinj) W.finite_toSet
  intro u hu
  exact Finset.mem_biUnion.mpr ⟨u.r,Finset.mem_univ _,Finset.mem_image.mpr
    ⟨(normalize p u).2,hT _ _ (normalized_SIntegral hp u hu.1),rfl⟩⟩
theorem primitive_family_card {p : I → ℕ} (hp : ∀ i,(p i).Prime)
    (hinj : Function.Injective p) (T : (I→Fin 4) → Finset (ℚ×ℚ)) (C : ℕ)
    (hT : ∀ r q,SIntegralModel p r q → q∈T r) (hC : ∀ r,(T r).card≤C) :
    Nat.card {u : Tuple I // PrimitiveTuple p u} ≤ 4^Fintype.card I*C := by
  let h := primitive_family_finite hp hinj T hT
  change Nat.card ↥({u | PrimitiveTuple p u} : Set (Tuple I)) ≤ _
  rw [Nat.card_eq_card_finite_toFinset h]
  exact primitive_card_bound hp hinj T C hT hC h.toFinset (fun u hu => h.mem_toFinset.mp hu)
/-- Once the reduced S-integral set is finite, all its points occur at one
coordinatewise threshold, and at every larger exponent vector. -/
theorem eventual_stabilization {p : I → ℕ} (hp : ∀ i,(p i).Prime)
    (hinj : Function.Injective p) (r : I→Fin 4) (T : Finset (ℚ×ℚ))
    (hT : ∀ q,q∈T ↔ SIntegralModel p r q) :
    ∃ k : I→ℕ, ∀ l : I→ℕ, (∀ i,k i≤l i) → ∀ q : ℚ×ℚ,
      SIntegralModel p r q ↔
      ∃ u : Tuple I, u.r=r ∧ u.k=l ∧ OnModel p u ∧ (normalize p u).2=q := by
  have hclear : ∀ q : T, ∃ k : I→ℕ, Clears p k 2 q.val.1 ∧ Clears p k 3 q.val.2 := by
    intro q
    have hq := (hT q.val).1 q.prop
    exact supported_pair_clears hp hinj hq.2.1 hq.2.2
  choose K hKx hKy using hclear
  let k := fun i => ∑ q ∈ T.attach, K q i
  refine ⟨k,?_⟩
  intro l hl q
  constructor
  · intro hq
    let j : T := ⟨q,(hT q).2 hq⟩
    have hk : ∀ i,K j i≤l i := by
      intro i
      exact (Finset.single_le_sum (f:=fun v:T => K v i) (fun _ _ => Nat.zero_le _) (Finset.mem_attach _ j)).trans (hl i)
    exact lift_model hp hq.1 (clears_monotone hp hk (hKx j)) (clears_monotone hp hk (hKy j))
  · rintro ⟨u,hr,_,hu,hq⟩
    simpa [hr,hq] using normalized_SIntegral hp u hu
end
end Walsh

#print axioms Walsh.primitive_card_bound
#print axioms Walsh.primitive_family_finite
#print axioms Walsh.primitive_family_card
#print axioms Walsh.eventual_stabilization
