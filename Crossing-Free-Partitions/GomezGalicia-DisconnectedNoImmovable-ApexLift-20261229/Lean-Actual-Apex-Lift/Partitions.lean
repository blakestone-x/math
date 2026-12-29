import Geometry
namespace ApexLift
open scoped BigOperators
variable {C I W : Type*} [Fintype C] [Fintype I] [DecidableEq C] [DecidableEq I]
  [AddCommGroup W] [Module ℝ W]
variable {k : ℕ}

def fiber {X : Type*} [Fintype X] (P : X→Fin k) (j : Fin k) : Finset X :=
  Finset.univ.filter (fun x=>P x=j)

noncomputable def sourceHull (p : C→W) (P : C→Fin k) (j : Fin k) : Set W :=
  convexHull ℝ (p '' (fiber P j:Set C))

def CoreCF (p : C→W) (P : C→Fin k) : Prop :=
  ∀ j l,j≠l→Disjoint (sourceHull p P j) (sourceHull p P l)

def LiftCF (p : C→W) (P : (C⊕I)→Fin k) : Prop :=
  ∀ j l,j≠l→Disjoint (fullHull p (fiber P j)) (fullHull p (fiber P l))

def restrict (P : (C⊕I)→Fin k) : C→Fin k := fun c=>P (Sum.inl c)

noncomputable def coreEmbed : W→ₗ[ℝ] (W×(I→ℝ)) := LinearMap.inl ℝ W (I→ℝ)

omit [Fintype I] [DecidableEq I] in theorem coreEmbed_injective : Function.Injective (coreEmbed (W:=W) (I:=I)) :=
  fun _ _ h=>congrArg Prod.fst h

omit [DecidableEq C] in theorem core_set_image (p : C→W) (P : (C⊕I)→Fin k) (j : Fin k) :
    lift p '' (coreLabels (fiber P j):Set (C⊕I))=
      coreEmbed '' (p '' (fiber (restrict P) j:Set C)) := by
  ext z
  constructor
  · rintro ⟨x,hx,rfl⟩
    have hh:=Finset.mem_filter.mp hx
    cases x with
    | inl c =>
      refine ⟨p c,⟨c,?_,rfl⟩,rfl⟩
      simpa [fiber,restrict] using hh.1
    | inr i => simp at hh
  · rintro ⟨y,⟨c,hc,rfl⟩,rfl⟩
    refine ⟨Sum.inl c,?_,rfl⟩
    simpa [coreLabels,fiber,restrict] using hc

omit [DecidableEq C] in theorem coreHull_image (p : C→W) (P : (C⊕I)→Fin k) (j : Fin k) :
    coreHull p (fiber P j)=coreEmbed '' sourceHull p (restrict P) j := by
  unfold coreHull fullHull sourceHull
  rw [core_set_image,LinearMap.image_convexHull]

theorem disjoint_image_iff {X Y : Type*} (f : X→Y) (hf : Function.Injective f) (A B : Set X) :
    Disjoint (f '' A) (f '' B) ↔ Disjoint A B := by
  constructor
  · intro h
    apply Set.disjoint_left.mpr
    intro x ha hb
    exact Set.disjoint_left.mp h ⟨x,ha,rfl⟩ ⟨x,hb,rfl⟩
  · intro h
    apply Set.disjoint_left.mpr
    intro z ha hb
    obtain ⟨x,hx,rfl⟩:=ha
    obtain ⟨y,hy,he⟩:=hb
    exact Set.disjoint_left.mp h hx ((hf he) ▸ hy)

theorem fiber_disjoint {X : Type*} [Fintype X] (P : X→Fin k) {j l : Fin k} (h : j≠l) :
    Disjoint (fiber P j) (fiber P l) := by
  apply Finset.disjoint_left.mpr
  intro x hx hy
  have hx':P x=j := by simpa [fiber] using hx
  have hy':P x=l := by simpa [fiber] using hy
  exact h (hx'.symm.trans hy')

theorem lift_crossing_iff (p : C→W) (hp : Function.Injective p) (P : (C⊕I)→Fin k) :
    LiftCF p P ↔ CoreCF p (restrict P) := by
  constructor <;> intro H j l hj
  · have he := (apex_hulls_disjoint_iff p hp (fiber P j) (fiber P l) (fiber_disjoint P hj)).1 (H j l hj)
    rw [coreHull_image,coreHull_image] at he
    exact (disjoint_image_iff _ coreEmbed_injective _ _).1 he
  · apply (apex_hulls_disjoint_iff p hp (fiber P j) (fiber P l) (fiber_disjoint P hj)).2
    rw [coreHull_image,coreHull_image]
    exact (disjoint_image_iff _ coreEmbed_injective _ _).2 (H j l hj)

end ApexLift
#print axioms ApexLift.fiber
#print axioms ApexLift.sourceHull
#print axioms ApexLift.CoreCF
#print axioms ApexLift.LiftCF
#print axioms ApexLift.restrict
#print axioms ApexLift.coreEmbed
#print axioms ApexLift.coreEmbed_injective
#print axioms ApexLift.core_set_image
#print axioms ApexLift.coreHull_image
#print axioms ApexLift.disjoint_image_iff
#print axioms ApexLift.fiber_disjoint
#print axioms ApexLift.lift_crossing_iff
