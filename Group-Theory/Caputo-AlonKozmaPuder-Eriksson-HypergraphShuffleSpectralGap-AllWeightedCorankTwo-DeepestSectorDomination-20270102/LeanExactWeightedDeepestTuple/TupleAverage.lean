import TupleSupport
import Mathlib.GroupTheory.Perm.Support
import Mathlib.GroupTheory.GroupAction.Basic
open scoped BigOperators
namespace CaputoTuple
variable {A : Type*} [Fintype A] [DecidableEq A] {j : ℕ}
def supported (E : Finset A) : Subgroup (Equiv.Perm A) where
  carrier := {e | ∀ x∉E,e x=x}
  one_mem' := by simp
  mul_mem' := by
    intro e f he hf x hx
    change e (f x)=x
    rw [hf x hx,he x hx]
  inv_mem' := by
    intro e he x hx
    change e.symm x=x
    exact e.symm_apply_eq.mpr (he x hx).symm
noncomputable instance supportedFintype (E : Finset A) : Fintype (supported E) := Fintype.ofFinite _
def actTuple (e : Equiv.Perm A) (t : Tuple A j) : Tuple A j := e∘t
omit [Fintype A] [DecidableEq A] in
theorem actTuple_injective_iff (e : Equiv.Perm A) (t : Tuple A j) :
    Function.Injective (actTuple e t) ↔ Function.Injective t := by
  constructor
  · intro h x y hxy
    exact h (congrArg e hxy)
  · intro h
    exact e.injective.comp h
omit [Fintype A] [DecidableEq A] in
theorem actTuple_replace (e : Equiv.Perm A) (t : Tuple A j) (i : Fin j) (x : A) :
    actTuple e (replace t i x)=replace (actTuple e t) i (e x) := by
  funext k
  by_cases hk : k=i
  · subst k
    simp [actTuple,replace]
  · simp [actTuple,replace,hk]
def ZeroOutside (f : Tuple A j→ℂ) : Prop := ∀ t,¬Function.Injective t→f t=0
def DeleteZero (f : Tuple A j→ℂ) : Prop := ∀ t i,(∑ x : A,f (replace t i x))=0
noncomputable def projection (E : Finset A) (f : Tuple A j→ℂ) (t : Tuple A j) : ℂ :=
  (∑ e : supported E,f (actTuple e.1 t))/(Fintype.card (supported E):ℂ)
omit [DecidableEq A] in
theorem projection_linear (E : Finset A) (f g : Tuple A j→ℂ) (a b : ℂ) (t : Tuple A j) :
    projection E (fun t=>a*f t+b*g t) t=a*projection E f t+b*projection E g t := by
  unfold projection
  simp_rw [Finset.sum_add_distrib,←Finset.mul_sum]
  ring
omit [DecidableEq A] in
theorem projection_supported_invariant (E : Finset A) (f : Tuple A j→ℂ) (t : Tuple A j) (e : supported E) :
    projection E f (actTuple e.1 t)=projection E f t := by
  unfold projection
  congr 1
  apply Fintype.sum_equiv (Equiv.mulRight e)
  intro p
  rfl
omit [DecidableEq A] in
theorem projection_zeroOutside (E : Finset A) {f : Tuple A j→ℂ} (hf : ZeroOutside f) :
    ZeroOutside (projection E f) := by
  intro t ht
  unfold projection
  simp [hf _ (fun h=>ht ((actTuple_injective_iff _ _).mp h))]
omit [DecidableEq A] in
theorem projection_deleteZero (E : Finset A) {f : Tuple A j→ℂ} (hf : DeleteZero f) :
    DeleteZero (projection E f) := by
  intro t i
  unfold projection
  rw [←Finset.sum_div]
  rw [Finset.sum_comm]
  have hh : (∑ e : supported E,∑ x : A,f (actTuple e.1 (replace t i x)))=0 := by
    apply Finset.sum_eq_zero
    intro e he
    simp_rw [actTuple_replace]
    have heq : (∑ x : A,f (replace (actTuple e.1 t) i (e.1 x)))=
      ∑ y : A,f (replace (actTuple e.1 t) i y) := Fintype.sum_equiv e.1 _ _ (fun x=>rfl)
    rw [heq,hf]
  rw [hh,zero_div]
omit [DecidableEq A] in
theorem projection_fixed_outside (E : Finset A) (f : Tuple A j→ℂ) (t : Tuple A j)
    (ht : ∀ i,t i∉E) : projection E f t=f t := by
  unfold projection
  have hh (e : supported E) : actTuple e.1 t=t := by
    funext i
    exact e.2 (t i) (ht i)
  simp_rw [hh]
  simp [nsmul_eq_mul,Fintype.card_ne_zero]
omit [DecidableEq A] in
theorem projection_idempotent (E : Finset A) (f : Tuple A j→ℂ) (t : Tuple A j) :
    projection E (projection E f) t=projection E f t := by
  unfold projection
  have hh (e : supported E) : projection E f (actTuple e.1 t)=projection E f t :=
    projection_supported_invariant E f t e
  change (∑ e : supported E,projection E f (actTuple e.1 t))/(Fintype.card (supported E):ℂ)=projection E f t
  simp_rw [hh]
  simp [nsmul_eq_mul,Fintype.card_ne_zero]
omit [Fintype A] in
theorem supported_swap (E : Finset A) {a b : A} (ha : a∈E) (hb : b∈E) :
    Equiv.swap a b∈supported E := by
  intro x hx
  exact Equiv.swap_apply_of_ne_of_ne (fun he=>hx (he.symm ▸ ha)) (fun he=>hx (he.symm ▸ hb))
theorem projection_replace_equal_inside (E : Finset A) (f : Tuple A j→ℂ)
    (t : Tuple A j) (ht : Function.Injective t) (i : Fin j) (hi : t i∈E)
    (x : A) (hx : x∈E) (hxu : x∉usedOthers t i) :
    projection E f (replace t i x)=projection E f t := by
  let e : supported E := ⟨Equiv.swap (t i) x,supported_swap E hi hx⟩
  have he : actTuple e.1 t=replace t i x := by
    funext k
    by_cases hk : k=i
    · subst k
      simp [e,actTuple,replace]
    · have hneq1 : t k≠t i := fun h=>hk (ht h)
      have hneq2 : t k≠x := fun h=>hxu (Finset.mem_image.mpr ⟨k,Finset.mem_erase.mpr ⟨hk,Finset.mem_univ _⟩,h⟩)
      simp [e,actTuple,replace,hk,Equiv.swap_apply_of_ne_of_ne hneq1 hneq2]
  rw [←he,projection_supported_invariant]
end CaputoTuple

#print axioms CaputoTuple.supported
#print axioms CaputoTuple.actTuple
#print axioms CaputoTuple.actTuple_injective_iff
#print axioms CaputoTuple.actTuple_replace
#print axioms CaputoTuple.ZeroOutside
#print axioms CaputoTuple.DeleteZero
#print axioms CaputoTuple.projection
#print axioms CaputoTuple.projection_linear
#print axioms CaputoTuple.projection_supported_invariant
#print axioms CaputoTuple.projection_zeroOutside
#print axioms CaputoTuple.projection_deleteZero
#print axioms CaputoTuple.projection_fixed_outside
#print axioms CaputoTuple.projection_idempotent
#print axioms CaputoTuple.supported_swap
#print axioms CaputoTuple.projection_replace_equal_inside
