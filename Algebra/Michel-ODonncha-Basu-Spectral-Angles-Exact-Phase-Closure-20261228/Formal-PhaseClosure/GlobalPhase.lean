import ComplexPhase
import Mathlib.Tactic

set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
namespace ComplexPhase
noncomputable section
open Finset
open scoped Real BigOperators
variable {V : Type*} [Fintype V] [LinearOrder V]

local instance : Infinite LinePhase := linePhase_infinite
local instance : DecidableEq LinePhase := Classical.decEq _

def Reach (pred : V→Finset V) (u v : V) : Prop :=
  Relation.ReflTransGen (fun j i=>j∈pred i) u v

def component (pred : V→Finset V) (u : V) : Finset V := by
  classical
  exact univ.filter fun v=>Reach pred u v ∧ Reach pred v u

theorem mem_component (pred : V→Finset V) (u v : V) :
    v∈component pred u ↔ Reach pred u v ∧ Reach pred v u := by
  classical
  simp [component]

theorem component_self (pred : V→Finset V) (u : V) : u∈component pred u :=
  (mem_component pred u u).2 ⟨Relation.ReflTransGen.refl,Relation.ReflTransGen.refl⟩

def componentPred (pred : V→Finset V) (u : V)
    (i : component pred u) : Finset (component pred u) :=
  univ.filter fun j=>(j:V)∈pred (i:V)

theorem mem_componentPred (pred : V→Finset V) (u : V) (i j : component pred u) :
    j∈componentPred pred u i ↔ (j:V)∈pred (i:V) := by simp [componentPred]

theorem lift_component_path (pred : V→Finset V) (u v w : V)
    (hv : v∈component pred u) (hw : w∈component pred u) (h : Reach pred v w) :
    Relation.ReflTransGen (fun j i=>j∈componentPred pred u i)
      (⟨v,hv⟩ : component pred u) ⟨w,hw⟩ := by
  unfold Reach at h
  induction h with
  | refl => exact Relation.ReflTransGen.refl
  | @tail x y hpre hxy ih =>
    have hx : x∈component pred u := by
      have hv' := (mem_component pred u v).1 hv
      have hw' := (mem_component pred u y).1 hw
      exact (mem_component pred u x).2 ⟨hv'.1.trans hpre,
        (Relation.ReflTransGen.single hxy).trans hw'.2⟩
    exact Relation.ReflTransGen.tail (ih hx) ((mem_componentPred pred u ⟨y,hw⟩ ⟨x,hx⟩).2 hxy)

theorem component_strong (pred : V→Finset V) (u : V) :
    StronglyConnected (componentPred pred u) := by
  intro v w
  exact lift_component_path pred u v w v.property w.property
    (((mem_component pred u v).1 v.property).2.trans ((mem_component pred u w).1 w.property).1)

def ancestors (pred : V→Finset V) (S : Finset V) (u : V) : Finset V := by
  classical
  exact S.filter fun v=>Reach pred v u

theorem mem_ancestors (pred : V→Finset V) (S : Finset V) (u v : V) :
    v∈ancestors pred S u ↔ v∈S ∧ Reach pred v u := by
  classical
  simp [ancestors]

theorem ancestors_mono (pred : V→Finset V) (S : Finset V) {u v : V} (h : Reach pred u v) :
    ancestors pred S u⊆ancestors pred S v := by
  intro w hw
  obtain ⟨hS,hR⟩ := (mem_ancestors pred S u w).1 hw
  exact (mem_ancestors pred S v w).2 ⟨hS,hR.trans h⟩

theorem minimal_ancestor_back (pred : V→Finset V) (S : Finset V) (u : V) (hu : u∈S)
    (hmin : ∀ v∈S,(ancestors pred S u).card≤(ancestors pred S v).card)
    (v : V) (hv : v∈S) (hvu : Reach pred v u) :
    Reach pred u v := by
  have hsub := ancestors_mono pred S hvu
  have he : ancestors pred S v=ancestors pred S u :=
    Finset.eq_of_subset_of_card_le hsub (hmin v hv)
  have hm : u∈ancestors pred S u := (mem_ancestors pred S u u).2 ⟨hu,Relation.ReflTransGen.refl⟩
  rw [←he] at hm
  exact ((mem_ancestors pred S v u).1 hm).2

theorem restrict_to_component (pred : V→Finset V) (lam : ℂ) :
    Realizable pred lam → ∃ u : V,Realizable (componentPred pred u) lam := by
  classical
  rintro ⟨z,⟨v,hv⟩,⟨M,hM,hrow⟩⟩
  let S := support z
  have hS : S.Nonempty := ⟨v,by simp [S,support,hv]⟩
  obtain ⟨u,hu,hmin⟩ := Finset.exists_min_image S (fun p=>(ancestors pred S p).card) hS
  let zC : component pred u→ℂ := fun i=>z i
  let MC : component pred u→component pred u→ℝ := fun i j=>M i j
  refine ⟨u,⟨zC,⟨⟨u,component_self pred u⟩,?_⟩,MC,?_,?_⟩⟩
  · simpa [S,support,zC] using hu
  · intro i j hj
    exact hM i j (by simpa [componentPred] using hj)
  · intro i
    have hzero : ∀ j : V,j∉component pred u → (M i j:ℂ)*z j=0 := by
      intro j hj
      by_cases hz : z j=0
      · simp [hz]
      · have hzS : j∈S := by simp [S,support,hz]
        have hm : M i j=0 := by
          apply hM i j
          intro hjp
          have hi := (mem_component pred u i).1 i.property
          have hju : Reach pred j u := (Relation.ReflTransGen.single hjp).trans hi.2
          have huj := minimal_ancestor_back pred S u hu hmin j hzS hju
          exact hj ((mem_component pred u j).2 ⟨huj,hju⟩)
        simp [hm]
    change ∑ j : component pred u,(M i j:ℂ)*z j=lam*z i
    calc
      _ = ∑ j∈component pred u,(M i j:ℂ)*z j := by
        exact Finset.sum_finset_coe (fun j : V => (M i j:ℂ)*z j) (component pred u)
      _ = ∑ j : V,(M i j:ℂ)*z j := Finset.sum_subset (Finset.subset_univ (component pred u)) (fun j _ hj=>hzero j hj)
      _ = _ := hrow i

theorem embed_component (pred : V→Finset V) (lam : ℂ) (u : V) :
    Realizable (componentPred pred u) lam → Realizable pred lam := by
  classical
  rintro ⟨z,⟨v,hv⟩,⟨M,hM,hrow⟩⟩
  let C := component pred u
  let z' : V→ℂ := fun i=>if hi:i∈C then z ⟨i,hi⟩ else 0
  let M' : V→V→ℝ := fun i j=>if hi:i∈C then if hj:j∈C then M ⟨i,hi⟩ ⟨j,hj⟩ else 0 else 0
  refine ⟨z',⟨v,?_⟩,M',?_,?_⟩
  · simpa [z',C,v.property] using hv
  · intro i j hj
    by_cases hi : i∈C <;> by_cases hjC : j∈C
    · simpa only [M',dif_pos hi,dif_pos hjC] using hM ⟨i,hi⟩ ⟨j,hjC⟩
        (by intro hh; exact hj ((mem_componentPred pred u _ _).1 hh))
    · simp [M',hi,hjC]
    · simp [M',hi]
    · simp [M',hi]
  · intro i
    by_cases hi : i∈C
    · have he : (∑ j,(M' i j:ℂ)*z' j) =
          ∑ j : C, (M ⟨i,hi⟩ j:ℂ)*z j := by
        calc
          _ = ∑ j∈C,(M' i j:ℂ)*z' j := (Finset.sum_subset (Finset.subset_univ C) (fun j _ hj=>by simp [M',hi,hj])).symm
          _ = ∑ j : C,(M' i j:ℂ)*z' j := (Finset.sum_finset_coe _ C).symm
          _ = _ := by
            apply Finset.sum_congr rfl
            intro j hj
            simp [M',z',hi,j.property]
      rw [he,hrow]
      simp [z',hi]
    · simp [M',z',hi]

theorem global_component_iff (pred : V→Finset V) (lam : ℂ) :
    Realizable pred lam ↔ ∃ u : V,Realizable (componentPred pred u) lam :=
  ⟨restrict_to_component pred lam,fun ⟨u,h⟩=>embed_component pred lam u h⟩

def makePattern (pred : V→Finset V) (h : ∀ i,(pred i).Nonempty) :
    PhaseClosure.Pattern V :=
  ⟨pred,fun i=>(pred i).min' (h i),fun i=>Finset.min'_mem _ _⟩

theorem component_pred_nonempty (pred : V→Finset V) (u : V) (lam : ℂ) (hl : lam≠0)
    (h : Realizable (componentPred pred u) lam) :
    ∀ i,(componentPred pred u i).Nonempty := by
  letI : Nonempty (component pred u) := ⟨⟨u,component_self pred u⟩⟩
  obtain ⟨z,hz,M,hM,hrow⟩ := (strong_realizable_iff_full _ lam hl (component_strong pred u)).1 h
  intro i
  by_contra hn
  have he : componentPred pred u i=∅ := Finset.not_nonempty_iff_eq_empty.mp hn
  have hm : ∀ j,M i j=0 := fun j=>hM i j (by simp [he])
  have hh := hrow i
  simp [hm] at hh
  exact hh.elim hl (hz i)

def globalAccept (pred : V→Finset V) (t : ℝ) : Prop :=
  ∃ u : V, ∃ h : ∀ i,(componentPred pred u i).Nonempty,
    ∃ s,PhaseClosure.solve (makePattern (componentPred pred u) h) (t:LinePhase)=some s

theorem global_solver_correct (pred : V→Finset V) (t : ℝ) :
    globalAccept pred t ↔ Realizable pred (rotation t) := by
  rw [global_component_iff]
  constructor
  · rintro ⟨u,h,s,hs⟩
    letI : Nonempty (component pred u) := ⟨⟨u,component_self pred u⟩⟩
    exact ⟨u,(strong_solver_correct (makePattern _ h) (component_strong pred u) t).1 ⟨s,hs⟩⟩
  · rintro ⟨u,hu⟩
    letI : Nonempty (component pred u) := ⟨⟨u,component_self pred u⟩⟩
    let h := component_pred_nonempty pred u (rotation t) (rotation_ne_zero t) hu
    obtain ⟨s,hs⟩ := (strong_solver_correct (makePattern _ h) (component_strong pred u) t).2 hu
    exact ⟨u,h,s,hs⟩

theorem component_card_le (pred : V→Finset V) (u : V) :
    Fintype.card (component pred u) ≤ Fintype.card V := by
  rw [Fintype.card_coe]
  exact Finset.card_le_univ _

theorem global_denominator_iff (pred : V→Finset V) (r s : ℚ) (h : r.den=s.den) :
    Realizable pred (rotation ((r:ℝ)*Real.pi)) ↔ Realizable pred (rotation ((s:ℝ)*Real.pi)) := by
  have ho := (rational_order r).trans (h.trans (rational_order s).symm)
  rw [←global_solver_correct,←global_solver_correct]
  unfold globalAccept
  constructor
  · rintro ⟨u,hp,w,hw⟩
    exact ⟨u,hp,w,(PhaseClosure.solve_same_order (makePattern _ hp) _ _ ho).symm.trans hw⟩
  · rintro ⟨u,hp,w,hw⟩
    exact ⟨u,hp,w,(PhaseClosure.solve_same_order (makePattern _ hp) _ _ ho).trans hw⟩

theorem global_generic_iff (pred : V→Finset V) (t u : ℝ)
    (ht : addOrderOf (t:LinePhase)=0 ∨ Fintype.card V<addOrderOf (t:LinePhase))
    (hu : addOrderOf (u:LinePhase)=0 ∨ Fintype.card V<addOrderOf (u:LinePhase)) :
    Realizable pred (rotation t) ↔ Realizable pred (rotation u) := by
  have he : ∀ v : V, ∀ hp : ∀ i,(componentPred pred v i).Nonempty,
      PhaseClosure.solve (makePattern _ hp) (t:LinePhase) =
      PhaseClosure.solve (makePattern _ hp) (u:LinePhase) := by
    intro v hp
    exact PhaseClosure.solve_generic_order (makePattern _ hp) _ _
      (ht.imp id (lt_of_le_of_lt (component_card_le pred v)))
      (hu.imp id (lt_of_le_of_lt (component_card_le pred v)))
  rw [←global_solver_correct,←global_solver_correct]
  unfold globalAccept
  constructor
  · rintro ⟨v,hp,w,hw⟩
    exact ⟨v,hp,w,(he v hp).symm.trans hw⟩
  · rintro ⟨v,hp,w,hw⟩
    exact ⟨v,hp,w,(he v hp).trans hw⟩

end
end ComplexPhase

#print axioms ComplexPhase.Reach
#print axioms ComplexPhase.component
#print axioms ComplexPhase.mem_component
#print axioms ComplexPhase.component_self
#print axioms ComplexPhase.componentPred
#print axioms ComplexPhase.mem_componentPred
#print axioms ComplexPhase.lift_component_path
#print axioms ComplexPhase.component_strong
#print axioms ComplexPhase.ancestors
#print axioms ComplexPhase.mem_ancestors
#print axioms ComplexPhase.ancestors_mono
#print axioms ComplexPhase.minimal_ancestor_back
#print axioms ComplexPhase.restrict_to_component
#print axioms ComplexPhase.embed_component
#print axioms ComplexPhase.global_component_iff
#print axioms ComplexPhase.makePattern
#print axioms ComplexPhase.component_pred_nonempty
#print axioms ComplexPhase.globalAccept
#print axioms ComplexPhase.global_solver_correct
#print axioms ComplexPhase.component_card_le
#print axioms ComplexPhase.global_denominator_iff
#print axioms ComplexPhase.global_generic_iff
