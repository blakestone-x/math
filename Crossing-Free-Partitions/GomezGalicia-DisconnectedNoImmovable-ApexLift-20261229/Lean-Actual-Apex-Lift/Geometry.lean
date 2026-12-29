import Mathlib.Analysis.Convex.Combination
import Mathlib.LinearAlgebra.Prod
import Mathlib.LinearAlgebra.Pi
import Mathlib.Tactic
namespace ApexLift
open scoped BigOperators
variable {C I W : Type*} [AddCommGroup W] [Module ℝ W] [DecidableEq C] [DecidableEq I]

noncomputable def lift (p : C→W) : C⊕I→W×(I→ℝ)
  | Sum.inl c => (p c,0)
  | Sum.inr i => (0,Pi.single i 1)

omit [Module ℝ W] [DecidableEq C] in theorem lift_injective (p : C→W) (hp : Function.Injective p) : Function.Injective (lift (I:=I) p) := by
  intro a b he
  cases a with
  | inl a =>
    cases b with
    | inl b =>
      have h := congrArg Prod.fst he
      exact congrArg Sum.inl (hp h)
    | inr b =>
      have h:=congrArg (fun z:W×(I→ℝ)=>z.2 b) he
      simp [lift] at h
  | inr a =>
    cases b with
    | inl b =>
      have h:=congrArg (fun z:W×(I→ℝ)=>z.2 a) he
      simp [lift] at h
    | inr b =>
      by_cases h:a=b
      · rw [h]
      · have hh:=congrArg (fun z:W×(I→ℝ)=>z.2 a) he
        simp [lift,Pi.single_eq_of_ne h] at hh

noncomputable def fullHull (p : C→W) (A : Finset (C⊕I)) : Set (W×(I→ℝ)) :=
  convexHull ℝ (lift p '' (A:Set (C⊕I)))

def coreLabels (A : Finset (C⊕I)) : Finset (C⊕I) :=
  A.filter (fun x=>x.isLeft)

noncomputable def coreHull (p : C→W) (A : Finset (C⊕I)) : Set (W×(I→ℝ)) :=
  fullHull p (coreLabels A)

omit [DecidableEq C] [DecidableEq I] in theorem core_subset (A : Finset (C⊕I)) : coreLabels A⊆A := Finset.filter_subset _ _

omit [DecidableEq C] in theorem hull_weights (p : C→W) (hp : Function.Injective p) (A : Finset (C⊕I)) (z : W×(I→ℝ)) :
    z∈fullHull p A ↔ ∃ w : (C⊕I)→ℝ, (∀ x∈A,0≤w x) ∧
      ∑ x∈A,w x=1 ∧ ∑ x∈A,w x • lift p x=z := by
  classical
  unfold fullHull
  rw [←Finset.coe_image,Finset.mem_convexHull']
  constructor
  · rintro ⟨w,hw,hs,hz⟩
    refine ⟨w∘lift p,fun x hx=>hw _ (Finset.mem_image_of_mem _ hx),?_,?_⟩
    · rw [Finset.sum_image (fun a _ b _ h=>lift_injective p hp h)] at hs
      exact hs
    · rw [Finset.sum_image (fun a _ b _ h=>lift_injective p hp h)] at hz
      exact hz
  · rintro ⟨w,hw,hs,hz⟩
    let f : W×(I→ℝ)→ℝ:=fun y=>if h:∃ x,lift p x=y then w (Classical.choose h) else 0
    have hf : ∀ x:C⊕I,f (lift p x)=w x := by
      intro x
      unfold f
      let h:∃ t,lift p t=lift p x:=⟨x,rfl⟩
      rw [dif_pos h,lift_injective p hp (Classical.choose_spec h)]
    refine ⟨f,?_,?_,?_⟩
    · intro y hy
      obtain ⟨x,hx,rfl⟩:=Finset.mem_image.mp hy
      rw [hf]
      exact hw x hx
    · rw [Finset.sum_image (fun a _ b _ h=>lift_injective p hp h)]
      simp_rw [hf]
      exact hs
    · rw [Finset.sum_image (fun a _ b _ h=>lift_injective p hp h)]
      simp_rw [hf]
      exact hz

noncomputable def coord (i : I) : (W×(I→ℝ))→ₗ[ℝ] ℝ :=
  (LinearMap.proj i).comp (LinearMap.snd ℝ W (I→ℝ))

theorem coord_lift (p : C→W) (i : I) (x : C⊕I) :
    coord i (lift p x)=if x=Sum.inr i then 1 else 0 := by
  cases x with
  | inl c => simp [coord,lift]
  | inr j =>
    by_cases h:j=i
    · subst j; simp [coord,lift]
    · simp [coord,lift,h]

theorem coord_weight (p : C→W) (A : Finset (C⊕I)) (w : (C⊕I)→ℝ) (i : I) :
    coord i (∑ x∈A,w x • lift p x)=if Sum.inr i∈A then w (Sum.inr i) else 0 := by
  rw [map_sum]
  simp_rw [map_smul,smul_eq_mul,coord_lift]
  simp

omit [DecidableEq C] in theorem remove_zero_apices (p : C→W) (hp : Function.Injective p)
    (A : Finset (C⊕I)) (z : W×(I→ℝ)) (w : (C⊕I)→ℝ)
    (hw : ∀ x∈A,0≤w x) (hs : ∑ x∈A,w x=1) (hz : ∑ x∈A,w x • lift p x=z)
    (hzero : ∀ i,Sum.inr i∈A→w (Sum.inr i)=0) :
    z∈coreHull p A := by
  apply (hull_weights p hp _ _).2
  refine ⟨w,fun x hx=>hw x (core_subset A hx),?_,?_⟩
  · rw [Finset.sum_subset (core_subset A)]
    · exact hs
    · intro x hx hnot
      cases x with
      | inl c => exact (hnot (by simp [coreLabels,hx])).elim
      | inr i => exact hzero i hx
  · rw [Finset.sum_subset (core_subset A)]
    · exact hz
    · intro x hx hnot
      cases x with
      | inl c => exact (hnot (by simp [coreLabels,hx])).elim
      | inr i => rw [hzero i hx,zero_smul]

theorem apex_hulls_disjoint_iff (p : C→W) (hp : Function.Injective p)
    (A B : Finset (C⊕I)) (hAB : Disjoint A B) :
    Disjoint (fullHull p A) (fullHull p B) ↔ Disjoint (coreHull p A) (coreHull p B) := by
  constructor
  · intro H
    apply Set.disjoint_left.mpr
    intro z ha hb
    exact Set.disjoint_left.mp H
      (convexHull_mono (Set.image_mono (core_subset A)) ha)
      (convexHull_mono (Set.image_mono (core_subset B)) hb)
  · intro H
    apply Set.disjoint_left.mpr
    intro z ha hb
    obtain ⟨w,hw,hs,hz⟩:=(hull_weights p hp A z).1 ha
    obtain ⟨u,hu,ht,hq⟩:=(hull_weights p hp B z).1 hb
    have hwa : ∀ i,Sum.inr i∈A→w (Sum.inr i)=0 := by
      intro i hi
      have hnot : Sum.inr i∉B := fun h=>Finset.disjoint_left.mp hAB hi h
      have he:=coord_weight p A w i
      have he' := coord_weight p B u i
      rw [hz,if_pos hi] at he
      rw [hq,if_neg hnot] at he'
      exact he.symm.trans he'
    have hub : ∀ i,Sum.inr i∈B→u (Sum.inr i)=0 := by
      intro i hi
      have hnot : Sum.inr i∉A := fun h=>Finset.disjoint_left.mp hAB h hi
      have he:=coord_weight p A w i
      have he' := coord_weight p B u i
      rw [hz,if_neg hnot] at he
      rw [hq,if_pos hi] at he'
      exact he'.symm.trans he
    exact Set.disjoint_left.mp H (remove_zero_apices p hp A z w hw hs hz hwa)
      (remove_zero_apices p hp B z u hu ht hq hub)

end ApexLift
#print axioms ApexLift.lift
#print axioms ApexLift.lift_injective
#print axioms ApexLift.fullHull
#print axioms ApexLift.coreLabels
#print axioms ApexLift.coreHull
#print axioms ApexLift.core_subset
#print axioms ApexLift.hull_weights
#print axioms ApexLift.coord
#print axioms ApexLift.coord_lift
#print axioms ApexLift.coord_weight
#print axioms ApexLift.remove_zero_apices
#print axioms ApexLift.apex_hulls_disjoint_iff
