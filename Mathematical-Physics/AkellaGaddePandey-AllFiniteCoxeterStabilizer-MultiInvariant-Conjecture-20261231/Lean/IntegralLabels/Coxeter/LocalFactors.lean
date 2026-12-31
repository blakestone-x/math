import Coxeter.Phase

open scoped BigOperators
namespace CoxeterLabels.Data
noncomputable section
attribute [local instance] Classical.propDecidable
set_option linter.unusedSectionVars false
variable {W I : Type*} [Group W] [Fintype W] [Fintype I] [DecidableEq I]
variable (C : Data W I)
variable {L : Type*} [AddCommGroup L] {A : I → Type*} [∀ i, AddCommGroup (A i)]
variable (p : ∀ i, L →+ A i)

def OppositeCompatible (v : W → L) : Prop :=
  ∀ x i, p i (v x) = -p i (v (x*C.s i))

theorem signed_twice (x : W) (a : L) : C.signed x (C.signed x a) = a := by
  by_cases h : C.evenLen x <;> simp [signed,h]

theorem signed_map (i : I) (x : W) (a : L) :
    p i (C.signed x a) = C.signed x (p i a) := by
  by_cases h : C.evenLen x <;> simp [signed,h]

theorem signed_neg {M : Type*} [AddCommGroup M] (x : W) (a : M) :
    C.signed x (-a) = -C.signed x a := by
  by_cases h : C.evenLen x <;> simp [signed,h]

theorem opposite_iff_signed (v : W → L) :
    C.OppositeCompatible p v ↔ C.Compatible p (fun x => C.signed x (v x)) := by
  constructor
  · intro h x i
    simp only [C.signed_map p,C.signed_shift]
    rw [h x i,C.signed_neg,map_neg,C.signed_map]
  · intro h x i
    have he := h x i
    simp only [C.signed_shift,map_neg,C.signed_map p] at he
    have hh := congrArg (C.signed x) he
    rw [C.signed_twice,C.signed_neg,C.signed_twice] at hh
    exact hh

def oppositeEquiv : {v : W → L // C.OppositeCompatible p v} ≃
    {v : W → L // C.Compatible p v} where
  toFun v := ⟨fun x => C.signed x (v.val x),(C.opposite_iff_signed p _).1 v.property⟩
  invFun v := ⟨fun x => C.signed x (v.val x),(C.opposite_iff_signed p _).2 (by
    have h : (fun x => C.signed x (C.signed x (v.val x))) = v.val :=
      funext fun x => C.signed_twice x _
    rw [h]; exact v.property)⟩
  left_inv v := Subtype.ext (funext fun x => C.signed_twice x _)
  right_inv v := Subtype.ext (funext fun x => C.signed_twice x _)

theorem opposite_card [Fintype L] :
    Nat.card {v : W → L // C.OppositeCompatible p v} =
      ∏ w : W, Nat.card (Supported p (C.desc w)) := by
  rw [Nat.card_congr (C.oppositeEquiv p),C.compatible_card p]

variable {U : I → Type*} [∀ i, Group (U i)]

-- Local representatives need not commute. Use one fixed order at every
-- even and odd vertex, then invert the entire ordered product at odd ones.
def factors (f : W → ∀ i, U i) (x : W) : ∀ i, U i :=
  (Finset.univ.toList.map fun w => if C.support w x then f w else 1).prod

theorem factors_apply (f : W → ∀ i, U i) (x : W) (i : I) :
    C.factors f x i =
      (Finset.univ.toList.map fun w => if C.support w x then f w i else 1).prod := by
  change Pi.evalMonoidHom U i ((Finset.univ.toList.map fun w =>
    if C.support w x then f w else 1).prod) = _
  rw [map_list_prod,List.map_map]
  congr 1
  apply List.map_congr_left
  intro w _
  by_cases h : C.support w x <;> simp [h]

theorem factors_shift (f : W → ∀ i,U i)
    (hf : ∀ w i, i ∉ C.desc w → f w i = 1) (x : W) (i : I) :
    C.factors f (x*C.s i) i = C.factors f x i := by
  rw [C.factors_apply,C.factors_apply]
  congr 1
  apply List.map_congr_left
  intro w _
  by_cases h : i ∈ C.desc w
  · rw [C.support_shift h]
  · simp [hf w i h]

def localRepresentative (f : W → ∀ i,U i) (x : W) : ∀ i,U i :=
  if C.evenLen x then C.factors f x else (C.factors f x)⁻¹

theorem localRepresentative_edge_inverse (f : W → ∀ i,U i)
    (hf : ∀ w i, i ∉ C.desc w → f w i = 1) (x : W) (i : I) :
    C.localRepresentative f x i * C.localRepresentative f (x*C.s i) i = 1 := by
  have hp := C.parity_flip x i
  have hs := C.factors_shift f hf x i
  by_cases h : C.evenLen x
  · have hn : ¬ C.evenLen (x*C.s i) := by tauto
    simp [localRepresentative,h,hn,hs]
  · have hy : C.evenLen (x*C.s i) := hp.2 h
    simp [localRepresentative,h,hy,hs]

variable {M : Type*} [Group M]
variable (tensor : (∀ i,U i) →* M) (stab : Multiplicative L →* M)

theorem factors_realize (c : W → L) (f : W → ∀ i,U i)
    (hf : ∀ w, tensor (f w) = stab (Multiplicative.ofAdd (c w))) (x : W) :
    tensor (C.factors f x) = stab (Multiplicative.ofAdd (C.expand c x)) := by
  unfold factors
  rw [map_list_prod,List.map_map]
  have he : (Finset.univ.toList.map (fun w =>
      tensor (if C.support w x then f w else 1))).prod =
      (Finset.univ.toList.map (fun w =>
        stab (if C.support w x then Multiplicative.ofAdd (c w) else 1))).prod := by
    congr 1
    apply List.map_congr_left
    intro w _
    by_cases h : C.support w x <;> simp [h,hf]
  rw [show (⇑tensor ∘ fun w => if C.support w x then f w else 1) =
      (fun w => tensor (if C.support w x then f w else 1)) from rfl,he]
  change (List.map ((⇑stab) ∘ (fun w => if C.support w x then Multiplicative.ofAdd (c w) else 1)) Finset.univ.toList).prod = _
  rw [← List.map_map,← map_list_prod,Finset.prod_map_toList]
  rfl

theorem localRepresentative_realize (c : W → L) (f : W → ∀ i,U i)
    (hf : ∀ w, tensor (f w) = stab (Multiplicative.ofAdd (c w))) (x : W) :
    tensor (C.localRepresentative f x) =
      stab (Multiplicative.ofAdd (C.signed x (C.expand c x))) := by
  by_cases h : C.evenLen x
  · simp [localRepresentative,signed,h,C.factors_realize tensor stab c f hf]
  · rw [localRepresentative,signed,if_neg h,if_neg h,map_inv,C.factors_realize tensor stab c f hf]
    change (stab (Multiplicative.ofAdd (C.expand c x)))⁻¹ = stab ((Multiplicative.ofAdd (C.expand c x))⁻¹)
    rw [map_inv]

-- Exact upgraded phase mechanism: for any opposite-compatible vertex labels,
-- choose local representatives for the coefficient stabilizers supported on
-- the descent parties. They realize the original global stabilizers and are
-- literal inverses on every paired local leg, without a commuting-local
-- factor or prime-dimension assumption.
theorem realize_with_edge_inverses [Finite L]
    (v : W → L) (hv : C.OppositeCompatible p v)
    (factor_exists : ∀ (a : L) (T : Finset I), (∀ i, i ∉ T → p i a = 0) →
      ∃ u : ∀ i,U i, tensor u = stab (Multiplicative.ofAdd a) ∧
        ∀ i, i ∉ T → u i = 1) :
    ∃ reps : W → ∀ i,U i,
      (∀ x, tensor (reps x) = stab (Multiplicative.ofAdd (v x))) ∧
      ∀ x i, reps x i * reps (x*C.s i) i = 1 := by
  let z : W → L := fun x => C.signed x (v x)
  let c := C.expansionEquiv.symm z
  have he : C.expand c = z := C.expansionEquiv.apply_symm_apply z
  have hc : C.CoeffOk p c := C.compatible_coeff p (by rw [he]; exact (C.opposite_iff_signed p v).1 hv)
  choose f hreal hsupport using fun w => factor_exists (c w) (C.desc w) (hc w)
  refine ⟨C.localRepresentative f,?_,C.localRepresentative_edge_inverse f hsupport⟩
  intro x
  rw [C.localRepresentative_realize tensor stab c f hreal,he]
  change stab (Multiplicative.ofAdd (C.signed x (C.signed x (v x)))) = _
  rw [C.signed_twice]

end
end CoxeterLabels.Data

#print axioms CoxeterLabels.Data.signed_twice
#print axioms CoxeterLabels.Data.signed_map
#print axioms CoxeterLabels.Data.signed_neg
#print axioms CoxeterLabels.Data.opposite_iff_signed
#print axioms CoxeterLabels.Data.opposite_card
#print axioms CoxeterLabels.Data.factors_apply
#print axioms CoxeterLabels.Data.factors_shift
#print axioms CoxeterLabels.Data.localRepresentative_edge_inverse
#print axioms CoxeterLabels.Data.factors_realize
#print axioms CoxeterLabels.Data.localRepresentative_realize
#print axioms CoxeterLabels.Data.realize_with_edge_inverses
