import Lift
open scoped BigOperators
namespace PebbleTwin
open PebbleBound
variable {V T : Type*} [Fintype V] [DecidableEq V] [Fintype T] [DecidableEq T]
def UniformTwinTemplate (G : SimpleGraph V) (τ : V→T) : Prop :=
  ∀ u v u' v' : V, τ u=τ u'→τ v=τ v'→u≠v→u'≠v'→(G.Adj u v ↔ G.Adj u' v')
abbrev positiveTarget (D : Stock V) := {v : V // 0<D v}
def refineCode (τ : V→T) (D : Stock V) (v : V) : Sum T (positiveTarget D) :=
  if h : 0<D v then Sum.inr ⟨v,h⟩ else Sum.inl (τ v)
abbrev RefinedType (τ : V→T) (D : Stock V) := Set.range (refineCode τ D)
noncomputable instance (τ : V→T) (D : Stock V) : Fintype (RefinedType τ D) := (Set.finite_range (refineCode τ D)).fintype
noncomputable instance (τ : V→T) (D : Stock V) : DecidableEq (RefinedType τ D) := Classical.decEq _
def refineMap (τ : V→T) (D : Stock V) (v : V) : RefinedType τ D :=
  ⟨refineCode τ D v,⟨v,rfl⟩⟩
omit [Fintype V] [DecidableEq V] [Fintype T] [DecidableEq T] in theorem refine_surjective (τ : V→T) (D : Stock V) : Function.Surjective (refineMap τ D) := by
  rintro ⟨i,hi⟩
  obtain ⟨v,hv⟩ := hi
  exact ⟨v,Subtype.ext hv⟩
omit [Fintype V] [DecidableEq V] [Fintype T] [DecidableEq T] in theorem refine_same_original (τ : V→T) (D : Stock V) {u v : V}
  (H : refineMap τ D u=refineMap τ D v) : τ u=τ v := by
  have h := congrArg Subtype.val H
  change refineCode τ D u=refineCode τ D v at h
  by_cases hu : 0<D u <;> by_cases hv : 0<D v <;>
    simp [refineCode,hu,hv] at h
  · exact congrArg τ h
  · exact h
omit [Fintype V] [DecidableEq V] [Fintype T] [DecidableEq T] in theorem refine_positive_single (τ : V→T) (D : Stock V) {u v : V} (hu : 0<D u)
  (H : refineMap τ D u=refineMap τ D v) : u=v := by
  have h := congrArg Subtype.val H
  change refineCode τ D u=refineCode τ D v at h
  by_cases hv : 0<D v <;> simp [refineCode,hu,hv] at h
  exact h
omit [DecidableEq V] [Fintype T] [DecidableEq T] in theorem refined_nonempty (τ : V→T) (D : Stock V) (i : RefinedType τ D) :
  (fiber (refineMap τ D) i).Nonempty := by
  obtain ⟨v,hv⟩ := refine_surjective τ D i
  exact ⟨v,(mem_fiber _ _ _).mpr hv⟩
omit [DecidableEq V] [Fintype T] [DecidableEq T] in theorem refined_target_singleton (τ : V→T) (D : Stock V) : TargetSingleton (refineMap τ D) D := by
  classical
  intro i h
  have h' : ∃ v∈fiber (refineMap τ D) i, 0<D v := by
    unfold DemandFree at h
    push Not at h
    obtain ⟨v,hv,h0⟩ := h
    exact ⟨v,hv,Nat.pos_of_ne_zero h0⟩
  obtain ⟨v,hv,hp⟩ := h'
  refine ⟨v,?_⟩
  ext w
  rw [Finset.mem_singleton,mem_fiber]
  constructor
  · intro hw
    exact (refine_positive_single τ D hp (((mem_fiber _ _ _).mp hv).trans hw.symm)).symm
  · rintro rfl
    exact (mem_fiber _ _ _).mp hv
omit [Fintype V] [DecidableEq V] [Fintype T] [DecidableEq T] in theorem refined_complete (G : SimpleGraph V) (τ : V→T) (D : Stock V) (H : UniformTwinTemplate G τ) :
  CompleteAcross G (refineMap τ D) := by
  intro u v u' v' hu hv hne hadj
  have hU := refine_same_original τ D hu
  have hV := refine_same_original τ D hv
  have hne' : u'≠v' := by intro he; subst v'; exact hne (hu.trans hv.symm)
  exact (H u v u' v' hU hV hadj.ne hne').mp hadj
omit [DecidableEq V] [DecidableEq T] in theorem refined_card_bound (τ : V→T) (D : Stock V) :
  Fintype.card (RefinedType τ D) ≤ Fintype.card T+(Finset.univ.filter (fun v => 0<D v)).card := by
  classical
  have h : Fintype.card (RefinedType τ D) ≤ Fintype.card (Sum T (positiveTarget D)) :=
    Fintype.card_le_of_injective Subtype.val Subtype.val_injective
  rw [Fintype.card_sum] at h
  have hcard : Fintype.card (positiveTarget D)=(Finset.univ.filter (fun v => 0<D v)).card :=
    Fintype.card_of_subtype _ (fun v => by simp)
  rw [hcard] at h
  exact h
omit [Fintype T] [DecidableEq T] in theorem arbitrary_support_refined_exact (G : SimpleGraph V) (τ : V→T) (C D : Stock V)
  (H : UniformTwinTemplate G τ) :
  Reachable G C D ↔ ∃ z : Flow (RefinedType τ D), AggregateFeasible G (refineMap τ D) C D z :=
  aggregate_exact G (refineMap τ D) C D (refined_nonempty τ D) (refined_target_singleton τ D) (refined_complete G τ D H)
end PebbleTwin
#print axioms PebbleTwin.UniformTwinTemplate
#print axioms PebbleTwin.positiveTarget
#print axioms PebbleTwin.refineCode
#print axioms PebbleTwin.RefinedType
#print axioms PebbleTwin.refineMap
#print axioms PebbleTwin.refine_surjective
#print axioms PebbleTwin.refine_same_original
#print axioms PebbleTwin.refine_positive_single
#print axioms PebbleTwin.refined_nonempty
#print axioms PebbleTwin.refined_target_singleton
#print axioms PebbleTwin.refined_complete
#print axioms PebbleTwin.refined_card_bound
#print axioms PebbleTwin.arbitrary_support_refined_exact
